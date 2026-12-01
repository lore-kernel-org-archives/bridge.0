Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148794;
	b=Gvbn4AiYQe4D4popnQwxcS2UjmWA4n4zqWd1ysvupLaUMQ5RDnaeMzPG4Zo5/5/+eOG2
	 kNhgooZZeQHahS/YF0Ngo1H4HVrueMpG/LrzkIfAa3/Y1A8wWldHWdbHK+WVtr5Dn2LXM
	 i5UnVavjo6987OSUn8mzGTMTrwPZvIrgK/XgP4h39gLN3ZWZWt34x7WRDxvjn51P5T0H2
	 4H9jvEamAEsPOnIGbogB6B4rglltA1EjeQndV7tAzzKBcloc/ByL9Lsg5nhmeNXzkziEF
	 t7RqhhXSqryz5kNcTxNeW/pjh1TO8pstrx6+ibhKhyWAoDhu29D8vX5BxXAv6sWArcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148794;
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
	bh=HCbYlC2h8cAx3w3J/+ao65ejn/CcoXCCWqbHJ/L6cCc=;
	b=lXc3ysvnPhB9tZ1CfsAF1Td+CNaBBACLF9ohUKik4DUxfsAhJnyzBQSxPhcSSsz0K3Q1
	 wlihTvVK3lVtbGYRJCmZaZ1PBIzxl30M/PmSVR3g8NPUek2yZdgV4mUhqAl4zwDiFVuVw
	 w6Uk8VbUJzfKSxc7XOwpzDKyU+4s6O6oFMtmyIFDYxl+Pav87Rf07IufatPITQx/tdQxn
	 yuZ+v6JbMV4LekFag4EndmwT/uIy1osjAiQqWzyoo3/QSDlH9Mqlo+52SPY30dcqxWZp5
	 iYT8Wm1wO+bF6vPQ6cPZeo/9WJ9OrL1wN56oWAnSFgR8ed2R3tGAJuVfCMequeRWpjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LQliK3Ju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.9
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010009.outbound.protection.outlook.com [52.101.56.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C37606A31A
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 18:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LQliK3Ju
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BQVcrrng/vp44Y1rDs/LpTYRtlcNbLQPPLssF6yQmcU0FMw74MCzJs0ksjbsCfdnbZO6MCxv2x1aqkZBeBrWQ473hFlI7/t/mitfCUVHzhshaJys16e3UxSHDPbyhVN1/jnXbak6QhEVNPe5YiCB0j+Wqmrb+CE1HJ3KsntgfMNjlhU0HZ7MqMPu/MljAjkZ7Ah9YzAOW0YwnBmQs3Q2RFHpgla3O/97dEKo7aAPpKTdSRXhtBZmNrncYnsKtXft0EGErrqdlCBEDi2QwvbBCDhWkqmRNt4+Rto4fMua0T6jok274lhbUmJGljBPE71mDRDSm6vPew01kHiYUq7zbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HCbYlC2h8cAx3w3J/+ao65ejn/CcoXCCWqbHJ/L6cCc=;
 b=luoWaKTxy1Gky66dKhhwDy/SKHtRd84JR+O2HW/4ulqP/fRbb7O9BxvQ0EBLh+e7e7/pPwqZt0J/Rqwz0NM2WWo7XRs25tYQDf8yWuIVHMBAHFgqXPTAS69twtXaqC5oEaQifG6aWnqeNjNQqCuOzKAb+1h0SY0uIwzA7sqc0Wx/KzcQR9eJ86jHCVBRmQ2Nmutna6EpNJ7sZQe0EqBi8eujCzpW0UK3+qYZevpYc4oYMRaxSDgM2izqdOvGCBLzm9n8ST7l7sm2MclAM/7PXsG+ZqrE8RY4g2k1U94ZE/wvlKIUnMVDmRiMXajaeKoMiS0Wh/Z+PdDCcAxGNVAf2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HCbYlC2h8cAx3w3J/+ao65ejn/CcoXCCWqbHJ/L6cCc=;
 b=LQliK3JuAvc9GFcGOreqJT9PkyY66ILvnaE+k8JPlpQuZ+d2GOSPIWqaL3FWtiiGyV8m41P0GJO+ZsphAC9q9nKM625Blx97nr6nmJFFYovsAu7Tr6Q0Pvhnwj4F94193oKbCc4jMOAI6q4uz09X8MRYzPMYQR9Qk2VaR4CQcBL7EHJ0z/51yZOybwM6Y5EKtrJChK46A8jvzptSywMt1P9XPx9xwfE+VVdw1iO8FCWE9ny7CkDdfwkwGvrd5/oczvpQQ4xCE90p7T0G3tf3LSYztIklCYyyHWLvT7sjZPwv4pt6C3XuDzKN+dq7Hy4dIO+5MLuqqwLIVJgPfJJhbQ==
Received: from CH2PR04CA0008.namprd04.prod.outlook.com (2603:10b6:610:52::18)
 by CH0PR12MB8532.namprd12.prod.outlook.com (2603:10b6:610:191::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 18:13:06 +0000
Received: from DM3PEPF000265B8.namprd04.prod.outlook.com
 (2603:10b6:610:52:cafe::ad) by CH2PR04CA0008.outlook.office365.com
 (2603:10b6:610:52::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 18:13:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DM3PEPF000265B8.mail.protection.outlook.com (10.167.23.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 18:13:06 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:12:32 -0800
Received: from tuxedo (10.126.230.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:12:26 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <petrm@nvidia.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <horms@kernel.org>,
	<netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>, <razor@blackwall.org>,
	<bridge@lists.linux.dev>, <idosch@nvidia.com>, <aroulin@nvidia.com>,
	<mlxsw@nvidia.com>, <shuah@kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH net-next v2 10/13] netlink: specs: rt-neigh: Extend the
 delneigh request attributes
In-Reply-To: <179613063220.3146.17330272143922251200@kernel.org> (netdev-bot's
	message of "Tue, 01 Dec 2026 13:10:32 +0000")
References: <7a506e52d16f9f27ccf76b58bdd0fdd4eacfc6b2.1796041491.git.petrm@nvidia.com>
	<179613063220.3146.17330272143922251200@kernel.org>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Tue, 1 Dec 2026 19:12:22 +0100
Message-ID: <87bj74uayh.fsf@pmachata.org>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B8:EE_|CH0PR12MB8532:EE_
X-MS-Office365-Filtering-Correlation-Id: a81b8fa5-de09-4bd0-cc34-08df4fd6bfb5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261026121527099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	ASrFr0cTBEcp/5/rKhrQ0TwbdbxW8f3VIPtR+IbgsJUCgZHTJgUGN66NSOfz5rPg3YywZzznSBPGByIu4Cyj+3mnORebkl2+bNBlqU1VHthS/wMEd7E/P98kJkK6UisLAgKUI5HL4IbfBbS5fm5+15e9/mqOHiWZODglC0tHtc5QFKJxmvnFtNwp9e5eW6p3dzgMlKDxMTU+DoHqmydoOjEbJM7x6yPc06LkP6UzpQ3M7RlpYFQp1KmpWtxlSxAy6lHYBBUPW05roaSVVbTab2aB1jZQuldD+xVYxIF1t7T54t1VjVL1+ubhg4XNICPbUnUeihMx3ecUccSNRtPLuQtcy+OeNcabfGAVFP/OQWRnUI1nI7aMlas/RjfCUq1sDQuYR4cSuTwGuXHUrsbQpWpn3nV0WvpiTK5HzWd5H+dlLlmUm/TEUIhFxaEQ0PYAqxGb2AZGiGPkAWdNu/LNGMREi/PMOXH8pjeKzSbPZqxQ1vj7G4VD4XZRM5tgek7aJKnfVDHZwRPP/kaTeWacWlo8EqbuY7kkl4u+P86Kja6bv/MGBTB40/j0FsCRIGe6ArLtE3eSGqJL7pI9hukQiN9foCLanrmr773uCQa0HvucrEYOTqDGtBz8Ge1LW9Za3yqBcjLqm51H3Nyp0IXLkDGZzEkiBZYhDE+vMJA3p3YNYPdREKuhNw4Y6px4721+VdK9YhnLTxFamf6ZskFtFQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZEudIgjrR4I1YAApedD8p/59q/6O2WDZZda9pLlksol/tkDX4Pu1k7VTGzCcRjjZSxehlbMPehPoTOyXOVXmyIl6An35ZIMkbHD1ysgrLBP7QdQtOHSMr96NVIM68/wZ3q51tcPw+BrQGZsEGmEeN4QhvN53h4EWork4kx0X1JcSPELhFZSORbJOAeXjigcH6ugV0FUmO2fqziBnHZERoylIL65eW6d7zuSuOMqK4QvuXeZMZ/L4bBszx0rklxhqyBxwx7O7lBGuI73VKTuYHQaEIyaG5659QBbbC3w1QePTR7vivt8/504aoY8oj0XE60lA3kUsESZ6pUYxbCmpDA0e39WjG7UgJtA10TFeVpqFLCil8lRO2Gg7ynUXbllS4mVwReO61nsPd0r2a+EabQ2rbDWjAHwhcWehOXRgRQ0G+TBqhhVbgHo5gxuuraEq
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:13:06.6512
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a81b8fa5-de09-4bd0-cc34-08df4fd6bfb5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265B8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8532

netdev-bot+sashiko@kernel.org writes:

>> diff --git a/Documentation/netlink/specs/rt-neigh.yaml b/Documentation/netlink/specs/rt-neigh.yaml
>> index 7929e667cc7a6..4dd4e3d997f09 100644
>> --- a/Documentation/netlink/specs/rt-neigh.yaml
>> +++ b/Documentation/netlink/specs/rt-neigh.yaml
>> @@ -380,7 +380,11 @@ operations:
>>            value: 29
>>            attributes:
>>              - dst
>> +            - lladdr
>> +            - vlan
>>              - ifindex
>> +            - ndm-state-mask
>> +            - ndm-flags-mask
>
> [Severity: Medium]
> The commit message says:
>
>   "The kernel accepts more attributes in an RTM_DELNEIGH request than the
>   spec lists."
>
> Should port, vni, src-vni and nh-id be added to this list too? This
> patch covers what the bridge driver reads. The VXLAN driver, which
> RTM_DELNEIGH also reaches, reads four more attributes from the delete
> request.

I don't need those attributes, so I didn't add them. Usually unnecessary
interfaces are not added.

> rt-neigh is built by the C YNL code generator. Without these four
> attributes in the list, the generated delneigh request has no fields
> for them. That means a C YNL user can't build any of these requests:

The first C YNL user can add the attributes they are missing.
