Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148777;
	b=Alowyk9NmBy3O21SbVUq4X1pv58O8uP+XIw6axm6eH8VUUR8fgykTyV/fqAqIKhRGx6u
	 4O5xtn3CaZhXoWgsoh5J53ag7wBPtZK0eRZCVXkpG+DDtcjv612gMHoGc0H/0h4E8TAd6
	 VgBJzp2IozZTk51O5gB5W2wsgKxAzjR7QSUrkNwOmUrfgGmHNm6FH2AnCxfCpXV8h4EZg
	 DIQJ/PIYAuU0QmJIaMlOke0Ea+6tYuPMZwFrUR+YGMqPi+8WNpqe8EFbDrhj1pWC+vJ2H
	 IVb1FMzMTvG0RpzSYTF9+wGwACg5tihjsLwvYEcwOY2s+ChK4XOQLn7BMKD9ZL6MtvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148777;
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
	bh=4jzq0EG1ppI2PnkGJwgmHr6jn78P/+jXrj72mJpAsek=;
	b=CfR1034vajoD9FThRdzEE1tFAL0BAWx6Xq43lUAnxsjkfV3BclM2OQqVLvD2dLYn4QU+
	 F1xIuURTi33scUnTLI4iiIaIGT8uvSmi5vrDF9HK4CCCb6JOq5wDoaIJK1JrFXUmWbx1J
	 K+dLIrVDDnPjIPipuPQ90tyDLz/jPbUb56bNAAVtMepT/kVgJVRzLZhlNKOEt8+5jjYIr
	 WKkJ+FGw4/exZRT7jV7EzwDH0oEbCzIevekO0dPqyurKtRh+KDaYKAsPjXCUyM0KTmCRl
	 ThNH0J0z2bttaGUjOnynef9E4OTniwmD1cvMM25idsGFvpF75yYl13JIqOy5jeMXxaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O697PUtU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.39
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012039.outbound.protection.outlook.com [40.107.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD4F606A32E
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 18:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD4F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O697PUtU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iftTYwE+tOCjc4tqIdF3t8VGHLQAz15EQ6zWjJYS5VrOeUetFML6FtIMXVWtla0IGktxuj6pRP5V4KnP9Poq72zrFq+QJXdbCL3TIvmaPpZdvQxtv4qHfDoEeGDb6mRkFyhsq7qLKCa59lXKk2Uw3j9mQJo70mY4XxYH9WVvHYfvrcAj94y8R9jTWmM16pH4xHojDrQnPS88tT5MFWFBIisiHlxvmIxtl5lZ3fa4y492CQvwXay4sHhnwWO/IfNh8hib5pkVDUutNwAKKLSMkqCk777zpu0DfRp5m1IQB3bkk7icQcRV4YFA/6eyoHhoGTVI912fwgnSsqz5JckM5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4jzq0EG1ppI2PnkGJwgmHr6jn78P/+jXrj72mJpAsek=;
 b=IKJZHUQo35AALjDcH+ri6VU2/uKjRjQEmdfXtjbA/oIgAAVggAx7PTRltGLOcLsU5fCQl1zBIrdROv9zeLdu/9VTQXjijSlgm5ace1bEHClefWug14qRvQgif9jwWmboIYUsf+0qDqLpe8hjrGMLeLrSCcjbwDGxkS7TePOPEiTkJab36XpxIHx06v0Sot/1BDG6SLbL0LMWQY227tRsBP3E/xBxBMudYdpjkwAKwIHlz+HuebxCdLxGpn+t53Wa/7UNRkXXOO99Pe8na5wqiYWctuo8G35RT5ntkA6WD9iZ+/F6MWJiC2FxdxCP0dHNGN8ZWmvlvrKi0LygxH/JCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4jzq0EG1ppI2PnkGJwgmHr6jn78P/+jXrj72mJpAsek=;
 b=O697PUtUz8nAo2KVlGNY7FISNLHvQ+JiTTtVMM3lXBpCJGDFcDYkVVxKglMRkeqsd5+FMbGOt42CpSa9iDFHcj5ZHgGG2+FZGEnCZsC8LipAAJ9bRaulqx8da9cLS35CFOmIgsI4BHjuqQTLULJo7f/nWBEFph8mV7Ooj4lLKHf61X//ovBB/1KRgEyKN+DKW/eXi5XkXwrkvHwqHIv38+98dP1oMBHieHD7XmqLjAfkfkpUS46QPywAu9BHfKfPhXRC4geHEToaUyX8pAMlPOQcgSKJzhuSO66CDAg94xDZHPqSolNv/jaK6b7qe4zqTiADJXQSucWX0h7PYZEbsg==
Received: from CH2PR17CA0030.namprd17.prod.outlook.com (2603:10b6:610:53::40)
 by IA4PR12MB989928.namprd12.prod.outlook.com (2603:10b6:207:112::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 18:12:53 +0000
Received: from DM3PEPF000265B9.namprd04.prod.outlook.com
 (2603:10b6:610:53:cafe::26) by CH2PR17CA0030.outlook.office365.com
 (2603:10b6:610:53::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 18:12:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DM3PEPF000265B9.mail.protection.outlook.com (10.167.23.246) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 18:12:52 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:12:19 -0800
Received: from tuxedo (10.126.230.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:12:13 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <petrm@nvidia.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <horms@kernel.org>,
	<netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>, <razor@blackwall.org>,
	<bridge@lists.linux.dev>, <idosch@nvidia.com>, <aroulin@nvidia.com>,
	<mlxsw@nvidia.com>, <shuah@kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH net-next v2 01/13] net: Introduce struct ndo_fdb_parms
In-Reply-To: <179613062858.3146.7650139922533019233@kernel.org> (netdev-bot's
	message of "Tue, 01 Dec 2026 13:10:28 +0000")
References: <36a8818d315eaf6de10f97d9f3c691d821664d85.1796041491.git.petrm@nvidia.com>
	<179613062858.3146.7650139922533019233@kernel.org>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Tue, 1 Dec 2026 19:12:10 +0100
Message-ID: <87ecc0uayt.fsf@pmachata.org>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B9:EE_|IA4PR12MB989928:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f6f47a3-a120-4ead-1074-08df4fd6b76b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|7416014|376014|36860700016|11063799006|4143699003|18002099003|3023799007|22082099003|10067099003|56012099006|261026121527099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	3h4mN0qV36NtbLlve64O4ZE1Woqa8s1VmV0+CHLCerDfpfEQuwr2UOZAuSZWmbzDTsmW9/3ZvpNobBpUxPK1mJelkFDw2/sDyFnV+HUsByw1ZBHkACGdrj3KDPAq1ejknyx8TxLIy1IF2wuQcdQNNK3PFtC4hCQMAHdMTDKJf2XSZPXGBR+GSsVnokY+tvp2Dgt+RL2m2+pTjWrF+wZBA1z9le8eFzMqfY5sUgevG1MS4pixaH5zeNJn7ARWwswSJ1SL2zuKiTbQxiPjyeSj/t4O4T3A4tK92Owqujjz6gYNxIiakiK/QwytSa2lhW5Op+T1GOKNJ2aKo+TRXFYCavSBXgvylxvCTvmuEOqsYwhct31fSOcCihE/X/9ce6b3qjVHKTAmyWorb65WeR1UNz/3SuCTttLbgUK1Li9DkqzUCZqZymHKWEgFqO+/tXuoEL2MyPAID8Sp+CqP4imwWH27Dw6alo75QaIyXfhvJvPS2FJDh1T0/oKfTZHE0aTichBDbaA4I8IlphPWZct5Un5Sonmt+OQlHFPzCPFJ1t1nVT/D12aAPWMRhaEJrQhgVX9W1Q/yCCsg4ZOK2wY/pHpw/6Yvwj/wfZLroT1PqBBOUPoovcLITB3iwPy4oAOoefTKC3MaxS9rUKPaE4PbzoMBBWR3miTQjsGm+LOn/Vd/GOO9LWOWeEQhm9cwJHZicy+xDOe2HpHrYRyQbPvr2w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(7416014)(376014)(36860700016)(11063799006)(4143699003)(18002099003)(3023799007)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o+KPCXYq3eBDw7srn/C4m8eLtiih1o/UQmGgEAsraFML/kdSi6PheiHq4vgAA/rLd2kBmoGgNH4so6fBRVfbWnfOXGNKRpczR7NVdjmKKGHYETh9sZInp/bBrq+HwFJ7T/6gXoV9K/1qKIt2V+Qe3DCf7z2p/hhUykhHJytvQ1sGHSon3mk+32zniYA4Xfb9UmJCZCfegIg0TUZwF6xZgWioe5d5qkH1ROVdex/m1DTxGddJOJrQq93/pfQIDXupkDYoNGQ78QAonwsJTSvGmvoTJJ2Pdc+6IZdjpmd0X8IC2mkzGrlZb3MUzkXbEGoHCy0J4oyB3c0OxTv5z4mTIaLIZfkM/AtBoFmZ39WEBxkXtzzbV/dqoL9rapOrkmeIGLEiyUE+27hQqkBVmuDbsCpz+cIXJUh9vC+ASH2EhlbTpI/SihxJpbXoQa0rPdE2
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:12:52.7414
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f6f47a3-a120-4ead-1074-08df4fd6b76b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265B9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB989928

netdev-bot+sashiko@kernel.org writes:

>> +/**
>> + * struct ndo_fdb_parms - parameters for ndo_fdb_{add,del,get}
>> + * @dev: device the FDB entry is added to, deleted from or looked up on
>> + * @addr: MAC address of the FDB entry
>> + * @vid: VLAN ID of the FDB entry, 0 if none
>> + * @flags: netlink message flags (NLM_F_*) of the request
>> + */
>
> [Severity: Low]
> Does the @flags description match how the struct is filled in for del and
> get?
>
> The kernel-doc says the struct carries the parameters for all three
> callbacks. It describes @flags as the NLM_F_* flags of the request,
> without limiting that to add. Only rtnl_fdb_add() sets the field:

...

> Could either .flags = nlh->nlmsg_flags be set in rtnl_fdb_del() and
> rtnl_fdb_get(), or @flags be documented as valid only for ndo_fdb_add?

It could, but it seemed like overkill, which is why I didn't do it.
