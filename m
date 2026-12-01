Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148769;
	b=ULqBxVTqlPe0akAl2s0st0ZlxGegAEZxswxVZKEa9/JdZNjzsjpqf67Tx6wY++gG5mOa
	 w/abB/7n2YfgPp55E5Kr6IcPsJyPwZSz2ZpaJu5wD9Jvjf4Jq8i/YP75kNyH9pFwIhlcJ
	 4ozlzNWaUHIhs8vP/vSYhe5sJEqLtCMMfnn6C9P2w0S9RmFU8vhKAORpYcC4x/zdVAzLf
	 x0HQyNeCcMmvXmXuwwlPkZ7T96M/TMhh73Q9ExGII97I0mUY1KenCbZ7u8u1JpbqkxkHR
	 Orf6fq9EbcC/SGpegaGREGMp8I030sceSk4GsgIs2TTmWBmxxm2DbcN2hjKqP9c4ZkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148769;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=HLqKXfEndYu9OJanfJk2yuAYA7UfYIkctmRVjTruRyQ=;
	b=ec4xQu3idRctaeP+EoK8XMxj4IJaUZtX+jzj0+WSsdESkPcjKQrbIwrlUKDcIXHOUWNE
	 40lyIvlJS7IXpoqR53Pb90crDntmoYbKRTjzrYt84L4bylTKq1ghlY1lA1kJ8jkf+WsU9
	 NSMOdD+KfWMVllY+u4kdxUYaZPh7SAHbMxj1nJEN/lBhtDqDLWh7JgqoCc04AzWrkdyxp
	 ifsjNIcZou74DlrZj1CcVTLUTpXlhrpKxWaT4OhVc6IMmL2nCOz4CgE75Qz0dHLSAhMcw
	 ROQbz50kbqKJV7QnKYCUPGj7RT0sfOVM7P/snrDs/C9FB/SDtgwU7UEeQo5aXhdkQdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p0Q4tJGv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.66
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011066.outbound.protection.outlook.com [52.101.57.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C380606A320
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 18:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C380606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p0Q4tJGv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zOWnrRUVpfdd4f68eU+2GWK4xh6UGkyP2eCpvoj2cJ0fwpju1y7W+VXBjVd4J90KzVGyGqYsyYdnIca2mjpxwRKuR1trfWOA/ibGfnTpUuSWO/rVEB849531z/2kSohB46btpdAtJMTZkYsd2dFhag5Olz2uR+/Fe6MwFkg9yqaiQL9Gmejlm70Jfy82PAFBfzbI4VtYY+AD0uRwP5MXauEZ4esScgjo2lvLlsJg2w+GjJfAxLMA48VGcos6cXGLAvx1ynZc+hTPqbkA4xLKXRZy/3Y8r4r5W1K3GsKfNnK5NbWf/D2Dy4Jahvl7RgHua0DEnEg+9qPPODyAc41H0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HLqKXfEndYu9OJanfJk2yuAYA7UfYIkctmRVjTruRyQ=;
 b=jJXi1DlJbXzrfHpNhvoDhMJyvIfBGvl+MqtgSFEaj+SykrLs3pBr6VjhD24imrd3fZwrLBe3YwYT+uCNFq9g56rZz5ZlpbXwnpTJ7glZEQsVvfJSW/6/+9hP2HuwX0Q9qwpkkNgd24DvTC1J3vLELUnBv4g4JpXq31oiy805pAMKFpsLPRtFVvDc8G995uII6zFL8dzxMEJiPLHbdi+igSGQyQf65ARr0VvZx4d4718aRxnRK7GdJG5dAHvK5xrKI3ws0UvsLztey1a5aNdxYZZutzumkcTRaACYKS5UhT0bAIsD4ni+1jqg86JCeGuRMQeJxxf++L6s/rdcnyZTHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HLqKXfEndYu9OJanfJk2yuAYA7UfYIkctmRVjTruRyQ=;
 b=p0Q4tJGvDRUxIADlUR4Dnyv70YZXEX9UsaLYanaBxw8/7GfDQrs/XPYe3YJ6mdmAFMBEIMdHug65VCpJIL2GEjLlzFrFCX59iIYz9DcAfydl+8Oj68PmhkJOkKWhug0KhIxH5uN6G0cRcU+rkF3lQK+Qbo1/+KnuFDTdOSaKqx9SkotPhAYsgfZedelDg7nEdFTv7D7ZcnXUWuNETlCGEP5W6l0MhgYGJZSv55fGzlpNiZ10h5/a/LIwlAQyA//0nMVvuKwJ47w3CbWjc28Jrgh1eg86A9u8/lxhdo3+O8iurGVUMno5KDIL5FWTOiFG/raYTTLlzr0vjywUq4XENw==
Received: from CH5PR05CA0009.namprd05.prod.outlook.com (2603:10b6:610:1f0::15)
 by SJ0PR12MB6807.namprd12.prod.outlook.com (2603:10b6:a03:479::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 18:12:39 +0000
Received: from DM3PEPF000265BB.namprd04.prod.outlook.com
 (2603:10b6:610:1f0:cafe::30) by CH5PR05CA0009.outlook.office365.com
 (2603:10b6:610:1f0::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 18:12:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DM3PEPF000265BB.mail.protection.outlook.com (10.167.23.248) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 18:12:38 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:12:06 -0800
Received: from tuxedo (10.126.230.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:12:00 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <petrm@nvidia.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <horms@kernel.org>,
	<netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>, <razor@blackwall.org>,
	<bridge@lists.linux.dev>, <idosch@nvidia.com>, <aroulin@nvidia.com>,
	<mlxsw@nvidia.com>, <shuah@kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH net-next v2 06/13] net: vxlan: Pass portid through FDB
 notifications
In-Reply-To: <179613063063.3146.13945368265097568130@kernel.org> (netdev-bot's
	message of "Tue, 01 Dec 2026 13:10:30 +0000")
References: <af8d0ed64ebffc05ed2d247dafd7a0adc2458f5f.1796041491.git.petrm@nvidia.com>
	<179613063063.3146.13945368265097568130@kernel.org>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Tue, 1 Dec 2026 19:11:52 +0100
Message-ID: <87h5gwuazb.fsf@pmachata.org>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BB:EE_|SJ0PR12MB6807:EE_
X-MS-Office365-Filtering-Correlation-Id: 1696a7c2-c56c-4977-e930-08df4fd6aecc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|36860700016|23010399003|82310400026|56012099006|11063799006|5023799004|10067099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|6133799003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	PrQMR7sjMQnQIZcQ70HhQHSJZpT9Rahd8YUVcVdLBCj+OLAbTGwwqD47Wo2zj441Sd2Z4oPJ/Edr4ZGGQzalCOFBCly5Q2kuYmV4PpRAoezoHvWlmtNDhOqJ7De+Wr4dUyaZY/vRWSv61R5zyqioKeAXs3tMDML0SBn1c5ULjG/O2w50uiLQ90S0lANArRWp1EjptDXq7bsfMKaDJRRm9N35GJLPvxqDFSsaGv7iJ3Drrpw6L4srLUC+8zdJfcVG3Q/HK0PqQGq45LORMOww1rJV2D39ftXGEnLoMNTgNgv7Mut8dI1QXdUoMJJuz91niTgG3171hmb99Qe5RyMufKTg7yfX0EFe3OjbAm/ahVOTqOmtonoUNK+b2SD2vlYFeWtg3POyfgX3e6uCHxXunx/b0WGYXXdrBe6DsK7ZW2+OQwYNjIRYdYfAhI2G7NQXZ1n6GncR2FE4Am05A+t3Wsvb+04SmYSIWm/pVUNG88t7ZcG5Arwda95hbSlcjmQkd3Lss6xEqsfTO9HwjjhLak9D2489aSyXWRanARGThAiY0+i4JzyK6fLffsPVkX7RjYuG2gbGLUGqGb0M394eTz0BBq/IqntuGM7VpNXylTCR4s73CWq5x0yizH/+303nKAKd2L7YdxrOJnC7TtWNj3G3I2fGwTolyVl0bOQYbr7G7ChUKJx7lr8Kr9lr70FzD1UXiQwzQGEJ8knmI3256g==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(36860700016)(23010399003)(82310400026)(56012099006)(11063799006)(5023799004)(10067099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(6133799003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Bj8IgS8BI/VUNRrqFqb/tP2iZMZCRRu112vAFbN4NAF9biIuoNsRSzgFR9y8QNo2Ueb+n2ud/DKYXF0KNeYHqpE0ZH/i2XLvL7RO6lstdrhhE2SVM7rXpn1abgE2dwEyHAskg567JWGvBpY4HNKLjiU8kxOVTKZpjh8OUxo7jpNtHAOlIIDgN6zOUDKlVhY5kptLi8mCXyP0qD36Fa+iNSebtyNPVgRJ5MBQvEZ2KRRO/8pg8MEblmG3SXbgrhKaOtmen72FJ/VdUVTzMpCY0SRMHfvUk5rbRLDAXVIXYVsqRP5+//zzOqlf2LGeqZR9bZuFYfVn5EfGYx9IBGa2+XJvrvugj51Ft38ZewrhWtLkusflBcufabwnWDIv+LH2YP8UnmPsRKMDBAVx1U3vzmTFvgiuHmQ7eNWAzdfr06aNww5DK/sAh5FiuEbp60HM
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:12:38.2789
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1696a7c2-c56c-4977-e930-08df4fd6aecc
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6807

netdev-bot+sashiko@kernel.org writes:

> This isn't a bug, just a note on parms->portid. At this commit,
> rtnl_fdb_add() and rtnl_fdb_del() in net/core/rtnetlink.c don't fill in
> .portid:
>
> net/core/rtnetlink.c:rtnl_fdb_add() {
>     ...
> 	parms = (struct ndo_fdb_parms) {
> 		.dev = dev,
> 		.addr = addr,
> 		.vid = vid,
> 		.flags = nlh->nlmsg_flags,
> 	};
>     ...
> }
>
> As a result, vxlan_fdb_add() and vxlan_fdb_delete() always read 0 here,
> even though the struct ndo_fdb_parms kernel-doc says "@portid: netlink
> port ID of the requester".
>
> The commit message already covers this:
>
>   "As rtnl_fdb_add() and rtnl_fdb_del() do not yet fill in the port ID in
>   struct ndo_fdb_parms, all notifications are still sent with zero."
>
> The later patch "net: rtnetlink: Report port ID in bridge and VXLAN FDB
> notifications" sets .portid in both functions, so nothing visible changes
> at this commit.

This is just a remark, no change is being suggested.

> Separately, rtnl_fdb_del() also never sets .flags, and it still doesn't at
> the end of the series. No ndo_fdb_del implementation reads parms->flags,
> and the compound literal zeroes the field. That wording goes back to the
> patch that added struct ndo_fdb_parms, not this one.
>
> Would it make sense to adjust the kernel-doc so it doesn't suggest that
> flags is filled in for deletes?

It could, but it seemed like overkill, which is why I didn't do it.
