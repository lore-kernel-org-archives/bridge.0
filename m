Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044241;
	b=UlqpYNwt9NpP22fJqHVvF+u4w1le/n2XQg/QmgB4xWuLbeldDpMs97huZDw3CWqQwW9c
	 Rxf7uVIjGDseBLNSKGdMgYqDo8dwEIIVzVxKMn238bI7Svy6BTnJZPWsN1WACe0SqJEKm
	 t9IPmnLsVaDj54vaP0pmb5dB9/BqRhVgwLI3gn6nj86uuz77aiOl7Qu7rZaH6YpQaZDBJ
	 rHEU+P+c64o6S4OeQQG+2gV/rqz3ggUfdZM3BMJNIODrb2K8kzjb5R9WjgrBjYyotMItX
	 CNISAOPUk9+3Tf58HdyK5X+mqki74/qPiTZgdxnZQQ0pjxYQanoh7hWwmgffqzeU1ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044241;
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
	bh=LFXBSEt8JjhnVWVRJpkRjRdhKwljGe3Da7TZsUS49Lk=;
	b=BKFXwdIfebm06wJjUaYvgtRsQRvPZioBaLfdW/OUjGVDxDJSuPwUrPpmD7E92meTZVDx
	 Dwb+FW+/fwpJWC8uLK1tYxiu39+eeLRclW4Ae5J3Rm7z1k0gfU6eZFKTLLa1P/0NBs/2B
	 Ypn0ij98/vBQtZCXzb8YH0oAnJDCCvKJZZ7h1fZIYWURrnRfEPEwzZWHG8/P7V8u4gk9I
	 eSL4dZZ1ahFjsdZ2DErrjxvpODtBTq4zbhK2oy/1w5MOnnjyLyKl+3nPJCiGPWfgzSJmJ
	 K66t2dud4ifoh+/4OSE8y+UfLWAWzriYnjKnHbuFvebYz1c+NgPwMRs+8UNbf9mc1gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c+xA+By6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012052.outbound.protection.outlook.com [52.101.43.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D939606A31C
	for <bridge@lists.linux.dev>; Mon, 30 Nov 2026 13:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D939606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c+xA+By6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ptS2Euyba4pTzF26ovDFqimKyaktbiHNq5uYyqe8+uEu2/cBHvgXr9WFgPD2lbpURTjapDIYmrJ/DJxJmNIhZb1txhg5bi3heIfroOoYAz1B7CPHY1g0p0UBcklMbj1bQHeJ84OmcKlmSrHewyRfQQQhIVKFeM7f4gGJVPasD6HzZbg4cfX8cJNYv0x6hOLM/sMGLXOyLmKe0F40WxgXoRs7WEYGn82PbApxLJn4blOg2kmhKxWpW7v5Dwtqd8jkC7XqBc4a4GbFCk11oXq9qperURQLRFAWzYniQe1pFt1B35sFY5DSBRF4sJmVxzVruoQeo5LuXsRDQ4t9nCL7Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LFXBSEt8JjhnVWVRJpkRjRdhKwljGe3Da7TZsUS49Lk=;
 b=sNRFz/f2TABuMM0BxO9hiG5BYmwTVSzMJi/fdTCTNcq12jNT17WdpH719XzdaCn949RwdQJQq11+XsNUxn6A0/6uUsQPCzimQF4EzeJvUq1cPN5bPtoUqzjNaotZ8qXS5J9ikLiWyFlT4Za9iXCYtx/oZbysdUJyieftc1TVqnb1SRVmiiDagF4pv90Ez3VH/sjVVgaWNZ46wpJBVi6JoyDqP9NTi3BOQl9qiaFTKyHLQDzAXjTyz3GsscUQEhXJRPtnfel7pOBgI8dhjh/hiMfUqSaW5wxrLPqGiDoT1qROcOtpv6VkXG87gaZRYFtCbi75Ahh8A26dkyvJNtwTvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LFXBSEt8JjhnVWVRJpkRjRdhKwljGe3Da7TZsUS49Lk=;
 b=c+xA+By6hk4fCnidCUHr5nWgHQnxMvRXCD7PKOkIx3SJkrCLbXjww4dwl3mwPvZGPcC1YJ07Sudk26G6i8b9mJmlzz7BFy9ubzPrIZshsAhi2og5sp9Rt8CjWOtTsN9Qv6dGFfWf2amhEUhCkS9QuHNtqe8kSKigRoxHySObRbG/L2Mf6oXKlz/KBg/Sbfx8SLg2jp9TTB8sOEy7TKGA3owBV48JlXJbm3ANNlF1MmoaZaG+prPpBVPte3plPTWjkzZs+YdcFks3oljC3yJjzBVkx9/b4rjt83H/tKzKgy211GD7wG7vGSeP/+tIb9iI7DUsZwLAcf5fcIZ0yefpJw==
Received: from BLAP220CA0011.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::16)
 by SJ0PR12MB6880.namprd12.prod.outlook.com (2603:10b6:a03:485::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.5; Mon, 30 Nov
 2026 13:10:34 +0000
Received: from MN7PEPF0000014D.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::a1) by BLAP220CA0011.outlook.office365.com
 (2603:10b6:208:32c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:10:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 MN7PEPF0000014D.mail.protection.outlook.com (10.167.254.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:10:33 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:10:10 -0800
Received: from tuxedo (10.126.231.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:10:04 -0800
From: Petr Machata <petrm@nvidia.com>
To: <willemb@google.com>
CC: Petr Machata <petrm@nvidia.com>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "Nikolay
 Aleksandrov" <razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Andy Roulin <aroulin@nvidia.com>, <mlxsw@nvidia.com>
Subject: Re: [PATCH net-next 00/13] net: Report requester's port ID in FDB
 notifications
In-Reply-To: <willemb.101cfd55e74b8@google.com> (willemb@google.com's message
	of "Sun, 29 Nov 2026 09:45:03 -0500")
References: <cover.1795447450.git.petrm@nvidia.com>
	<willemb.101cfd55e74b8@google.com>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Mon, 30 Nov 2026 14:10:01 +0100
Message-ID: <877bhuv51y.fsf@pmachata.org>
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
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014D:EE_|SJ0PR12MB6880:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f176bf3-dcbd-4627-e638-08df4ee35123
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|36860700016|82310400026|1800799024|11063799006|56012099006|10067099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	hhBTjrTvXE1hd2qKqyKMwpsROzPnEbmr5k2Qfri/pkBmg/IsENdGyNz5GfX++Wst6KpzGxvMkLEIc1Ri6VjY3DTjk/mrpE12WAIGUiLPUUiFy91LRunZhvjTylD24fLseHtctcvZ4syM9VVQRBKbBOeVU0IH5GriQbf7KfGEt41qnDjo57RqcGT5hD6syRIq7pTZg5+XrJdytYQq6VJPwC1dTy/KI39h3oDH1GTGojJdKSR8QVcyRd4QSwJ66b/7ROR8zKbCrICRyPS7hw1JATRFOzWwQyibETl2uAVCV5QUxszfg9Yaf+F3R+U3EHt7hNYar2ahTgZeXaYs10Dwb5OSrcxfxTc9Zuv1wm6JkZrgaMaXg39V3jQl2EwmdiKf500e8H7vCFd17hbfmi1rt0Bmqya7FYG/mYKkdgeXy2RalS9Ab7nXuWTMXEezBXODWFSB7Y8L6AUD83fiNjrNwcL9Tq/y77spigfDcTD/OGD/vSrBnzgFGU9xIA9N+x99BfAMET4X/UQZZMlle1iF2X6IMlJauTDeUefcP5cuRz5jPRMBXWsSrHxQ2rDn1zeLUa+6jIuIJc0l1wkHTLs4h8K+7HVCusy6KvLFDwO6/u0q/kEt6UF+g6giT4Q4XiYmUqrmDgVazo1Un7EXf3FCMvIdgeeydwau85iWOggrgCDC3DN0raONiu9yl4gooiiUx9XyqMA+mIi0DeQ0M6PT6w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(36860700016)(82310400026)(1800799024)(11063799006)(56012099006)(10067099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/MKB41YbTH97jmuUgl/9TP9xiTl7I9EJfIsHot2FXf/qc3UCmmXcO1ats4VrQnDMeDEVaVjZthM3EaB4qHUPulGeBrjftJK+hYGX+zMTEbR8AXzu00szmRaHAzoab53sYYS1O+C5Vq6c0lVdwbfrktxAYsNVJASRPUGTOZjZnyf/R6s75g6HVzCo0aSu7wVZPg3Zco4TK/D68/luTcu5d30QTr5wep7FBU4Q6ycm2R303nmNUqiDa54/zwXbVWcSrYYEtHz93IP1ZRYoPqScLFsfMX8EHwuj3kstD/GDWsaqhbcchZyx/QY7Zfu+/9DEKpQd2oRhmQiVuqbOAxjAbUNBSEQG3HU1zKARSac/OuitHjUSQK6c7gwRsJHuRtZsQ/BqkUuHyk9/H9tMzcrbBmjht88bv6Dat8JdsAe7mXZK5z+jISPZF8NLSYkEViZG
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:10:33.4020
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f176bf3-dcbd-4627-e638-08df4ee35123
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF0000014D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6880

willemb@google.com writes:

> This series no longer applies cleanly to current net-next (conflict in
> net/bridge/br_fdb.c reported by NIPA contest). Please rebase and
> repost v2 with Nikolay's Reviewed-by carried forward.

Resent.
