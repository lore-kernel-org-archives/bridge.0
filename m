Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043922;
	b=TjWWzIlcQnzCVRh4zyJOS2PxezRl6Zvf4U0MpESX0HJ5itnwqMCdyE4jh3iOUJCsLyBL
	 ldDmPljWIvcJ095qo4Sfts3wYDm0OEa6hy7/dkvEN6/Ps/Zf8r/UtMtaKV71WkLuIoapX
	 uABtfQsHAgRh3vlg7cEVI+RDWivDrgyVKLMP6dsf2x+0HMR6pat+bz1yk1Q4ZbN9M8b9W
	 vLcKYT4wJW8wM5qn8vMxT0g09A/9QG4fBb+738rgG00Bue/vTq7kfc9UoxohsxoWy7c9I
	 C0FdZNmd+6YY2mxk7HhnK5t064PkkeuXRTBAWjDsu/nytcVNViJjxpjVzYYdjQnbP0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043922;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oZZdmSaO3J+ABA+BuYn9Qr07vg7r/l5s6XRG9Q8nku4=;
	b=fUSSB49ujI/8m8sQy7Yw/inpmf9wJUYGp4cNXNjQKULs1c3Mkk1wcqZq1b3otnFKYayV
	 WRoPCWuPV5XlA6zjAO1t+8Jx73GbEvA+h/XZxjJP6j8OSywJ30zIcJYrPB/FBNwnQUfJB
	 VDsL+BcEB7en+Pq56oL/olVRapdxGrw/FhVKRnhZUJnlyFyrnkSDd8t93sKbuEUtxuNWv
	 2m5ChF1HdazY8GFvsrY1vl8pwN4JHkzSuV/T2TLHPKMI0AK/U6obXXVHYqJKPhDhSRwAL
	 1s7NkVzP4w+kJLnWNnOD/aII06+lZ46ztEEFwXnX8aOR9jZhzRb4elZx2UptajxrsVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rgabG8yL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.32
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012032.outbound.protection.outlook.com [52.101.48.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED4F606A32A
	for <bridge@lists.linux.dev>; Mon, 30 Nov 2026 13:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED4F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rgabG8yL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CNyLWwMAM4O3k5nwwHwzwccOuSJsJKwpo4yYvPjOYiZG53ZCX3q6sCJPKs/f4Bgbc7yTrvxg+DkuvUcVOMk5iBkTQvxlbsEeB2WbkdmgDUMfWGzzWY/xHqY4rBBRFuKSvYqz7Pkyk6kwUmk6s5cslrGYR6UeeCBB4MgTF32LeRv8yW2m+cVKzyP7OYsb5sWdmqiNtKy14XrPuc82Kn8DZU3QIBvSIuQW06TDUZSYbgjAP3ZU7R16HvFhq2dRc2CY0u/jnkXmSBsA2sFmEBoQ3SN+GIaapZYj6HkF2XMZTz0d4SIUJvKxNMsaAJbaSG6PaWadFTf5Vq94NevblQTCSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oZZdmSaO3J+ABA+BuYn9Qr07vg7r/l5s6XRG9Q8nku4=;
 b=Mz4D1HHozRPw3C7f91LCL7jwHRondRIREFRRbsk+FWiT2dBoMTRxptW/GxmsaXEgyZJ/nS6tO7TR3ssetsd9D3ONr12yiL12pHXZJuTq7U4gTVHS7kCTfblne7wLtt4S97jbqjfFeMw+O3ZWXFNrrbhAdoRoUt7xTKi1DWCvqm4RbnoQYKTuHbORvCtNUw8rjzocXZkeKx3V3SFv2Fiu5h4POUh6IJp0XSUQJ+QHkUuqImygyDhkcb5MVRaqKVB4BX7g/ojetb2BFWUuT3oeqC4WVA1hIYLmF8nvusApnX/AhSCw7bAbWv2ktUdg4KYCIQTEkFvalbzjGCC8OAmDtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oZZdmSaO3J+ABA+BuYn9Qr07vg7r/l5s6XRG9Q8nku4=;
 b=rgabG8yL6JwjSX9/dJQf0cHjtwk3OgVjgS6Y1EIDWkixq0duMUYx2NPS/xNaSedHhx9niPUm5SN/yPN7/jpz3HJTBO5ugfoQK6MSt2xG7mKbwkgBoWfOXXIQnSmk6g/wj3yHgciI8uYuW2C3FnI8ucy40xHdBuZjHOm8BHYE+A04HpBoPp2dFD3kUgzNDlw1Xq++d7RI1QmjyhCi3bXBQpOj95ChNoeOerpo/tuPa2LID4ry8B4QxlwPS/10Wy3Zhu/HcW0sb9MR3tq53ozcDiJzGrf75HIwyfR5J7NiPDDcCdPcBs2oECumxAovcQ6dxkSEc6DeycauhmELhWJPpg==
Received: from SJ0PR05CA0158.namprd05.prod.outlook.com (2603:10b6:a03:339::13)
 by MN0PR12MB6343.namprd12.prod.outlook.com (2603:10b6:208:3c0::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:05:17 +0000
Received: from SJ1PEPF00002327.namprd03.prod.outlook.com
 (2603:10b6:a03:339:cafe::4) by SJ0PR05CA0158.outlook.office365.com
 (2603:10b6:a03:339::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.4 via Frontend Transport; Mon, 30
 Nov 2026 13:05:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002327.mail.protection.outlook.com (10.167.242.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:05:16 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:04:55 -0800
Received: from tuxedo.docsis.vodafone.cz (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:04:49 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>
Subject: [PATCH net-next v2 07/13] net: rtnetlink: Report port ID in bridge and VXLAN FDB notifications
Date: Mon, 30 Nov 2026 14:03:23 +0100
Message-ID: <b0d8b822b04eebb3842528815a4027e4935e1f5f.1796041491.git.petrm@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796041491.git.petrm@nvidia.com>
References: <cover.1796041491.git.petrm@nvidia.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002327:EE_|MN0PR12MB6343:EE_
X-MS-Office365-Filtering-Correlation-Id: a63dc8f2-9961-4e40-e5ff-08df4ee2945b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	U+s1/9TDDxDxCWpx0qzbMtmIdjVoVVFDINXM6ldQMj02QStvZcFKyKVS+xqH/DpLfOCc0XeKpWM7iaLveEkFocdugUPOqYHeT35bJNYVGhmhvoIvDBiycXQgMSdZyE5wvDGzTgY7IcJzCZ/n5HJKpXj4Rq87EhBvW2+c9ueiQrWxaguZz98ZYcHe4YmqL5gxXuJJQbn2r/X09qYw/qH8eIwmp3qCK2ENLztjEVBB63sVt0bIbDmsu0EQPx6WUnVu1ovMOLgUCOuNA6zA7QfhEaRxCOdKZ8naX7YgP63L9CpADWclug2np8JbKXJPd3wRs3mIyfnQZONAp/9Hzk6sC7aam+KIPY3s2Z5QemwV3JFb2ZeCtt9iEtQ+j8/VKDyJtmQv3KNQU05mheEll2Dz78eTD6RfMCP6uikR5LaTjNnqCz0G2kLob01xxewTv4IMuElDzXIScd8B9fxHCAd6HHqjye5tMlBgVwCg2+uYARN812PTIuuxK9QBFMfz0rnEBFH0fggv8+nLBuPdnhVj9wpZE81Vmw7S3Tye6HspRNmeNP+SH51JTk7/uVSr8qSawcAtbuxrxh5a7dgZoQXbiCW1yne/NtpztI6A7N6UoMsX/ra6HsdbJDKVBC4podmxBLs5r5Sy5+mGgXCI+AlKPl487N53VIHjCbLIT3ng8hq78y6M6oZ0/HvbJOZBQa1B3EtUCxZGefK0FnSuSVMzxg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XA9Xfi5i3KhFMdUZhmzIYiA/4vqtZc3wx3NC2BdWHsZEo5T5baukRyxzVX0jNYQOM54H/wYQtMFq0j393qtbGYEq0zIikMzFYSN0McsQ25D1oz+DTbqRk7hZDpRN6CefcYoIVgLgf1Uk/TyPkoG45ojIhpZO0wX5CLFjsbySMMP6Oo3HbRAtQ+4/N6tQEkj52oV+E7pHWgqh5P0krHwTAEPdXqaknDWC4jVd8Xwdktm3mfL4LtNn5hnu1IG8YiQ3FKq6qLWtPARW2DmP9QnYUhcOPd8wBGuZTdMrQmGsGlgbi1AHWjSjr0T5Nwt9qXe+ztOxleLvWeV2dNeL1LbYlKRRYTB/2PbHC+Gs9LxqG2c1HoKbTCP5zcw/9JTfVPrmr4JFjn5RwQyEZEKoWVPzHP+UzPAMqBBVZ1cCKsP2wZQJ9Ej4ymUQ0WMqSssm+g6d
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:05:16.8149
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a63dc8f2-9961-4e40-e5ff-08df4ee2945b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002327.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6343

Commit 7b8f7a402d4c ("neighbour: fix nlmsg_pid in notifications") made
neighbour notifications carry the netlink port ID of the process that
triggered them in nlmsg_pid. Similarly route and nexthop update
notifications carry the port ID. This allows applications to tell
their own changes apart from those made by someone else. For
notifications related to FDB entries, port ID is currently always
zero, which makes this sort of notification filtering impossible.

After the preceding patches, port ID is available for bridge and VXLAN
to use by way of the struct ndo_fdb_parms' portid field, and the two
drivers pass the value through to the notifications. The field itself
however has so far been not initialized by rtnl_fdb_add() and
rtnl_fdb_del().

In this patch do that. With that, the RTM_NEWNEIGH and RTM_DELNEIGH
notifications that bridge and VXLAN FDB send carry the port ID.
Notifications that are not a result of a netlink request, such as
those for learning, aging, or switchdev events, still carry zero.

Bulk deletion (flush) goes through ndo_fdb_del_bulk instead, and is
converted in a separate patch.

Drivers other than bridge and VXLAN, which implement ndo_fdb_add and
ndo_fdb_del but fall back to the default implementations, still
report zero as well. That also is converted in a later patch.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 net/core/rtnetlink.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index f31549923848..e0d411c251aa 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -4857,6 +4857,7 @@ static int rtnl_fdb_add(struct sk_buff *skb, struct nlmsghdr *nlh,
 		.addr = addr,
 		.vid = vid,
 		.flags = nlh->nlmsg_flags,
+		.portid = NETLINK_CB(skb).portid,
 	};
 
 	err = -EOPNOTSUPP;
@@ -4927,6 +4928,7 @@ static int rtnl_fdb_del(struct sk_buff *skb, struct nlmsghdr *nlh,
 {
 	bool del_bulk = !!(nlh->nlmsg_flags & NLM_F_BULK);
 	struct net *net = sock_net(skb->sk);
+	u32 portid = NETLINK_CB(skb).portid;
 	const struct net_device_ops *ops;
 	struct ndmsg *ndm;
 	struct nlattr *tb[NDA_MAX+1];
@@ -4975,6 +4977,7 @@ static int rtnl_fdb_del(struct sk_buff *skb, struct nlmsghdr *nlh,
 			.dev = dev,
 			.addr = addr,
 			.vid = vid,
+			.portid = portid,
 		};
 	}
 
-- 
2.56.1

