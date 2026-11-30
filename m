Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043876;
	b=WU6xUiSRN5uBlAFXaS1XkbWW95DntddsAdayJZq46LENKL9zGtX020guzoiZzGvw+Wt2
	 61AIdkj8GviDtEJV/oYekzml336IQFBSzUzimJjJWYymmZLgp9GXoKuGvSewsF6yD/3e0
	 VZUQgK++Mb5gTJM5lSUxVFOG5nRejRAessFEK+FJRiKjE66eO0WdeB3NTZ26v1hfF9o5h
	 PSVBg7sFs6cgDyA2owrPEBpVJU4ERMxG6vvzro+ropNF3yOA/LuN6MJnUBpxZsLXwt/jp
	 WoIwEVee1vdJLw7izDEeFCFEu+tTODlr/zqZq8+eCstu6Pc5ChgLK7RTczCoqEY200g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043876;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=yCPQyW75G+6uY7NwaESrF6KyOZ970pMgDyYF731YCkc=;
	b=Y2MBZwJDmH4BUfy8hrEmr6OMMEVnB3Ngc1IRIE7fNh8WgcREfNbCw2oWWXb563D8heNw
	 hQtDE6MpcGqKMIhjOMKdmY8K27xlnM2KJlrOjqqanqJXiTCpBflLPUwFEEM8UxAOzlCHO
	 0iv8SqFBv3BVDaXp464SYLxD01s/AAVKt5UXOdqWCbMsqNItDpPM7S0fpvk+ncd98KXSC
	 NHRcZKK3bjB0kv5fi7mrODuzZ3AiUStgYZubhjAGzOm40OphijcvW/jZex+TGVoi5htYz
	 OAKCG8yZ17c6swO06KQSIDG6YujzcsWzY5C2x3pp+TRQbgI6oLCbxYVUWZGgAEp4msg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=anQak390;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.2
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011002.outbound.protection.outlook.com [52.101.57.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129B1606A325
	for <bridge@lists.linux.dev>; Mon, 30 Nov 2026 13:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 129B1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=anQak390
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IkYXfErnvcDO+f+S1MFJsaU6y3kVQ+Fslpa56APSmo+pW6M6FK5TlNV0704sRVIpPM+vNaQZKOr0EB2Kyweq836fgTaNHNNJJM8WnOF0aSiRZJ5gpiPom38Ae6OASYhqELI1SplUoMSgcvgjLNUR/3+hmW+AtsAhM65RG6+Z38g2MoTnvO0U9hymQz5lm54aluKyQ18vstkGO5O249wvhpr18xWfTvCiqDstWBsYxWgUf6S/CEH9LKQ8YdX++rdKxeaDa6A71zJt2LI7N2omo17JVIXpkiP+qQlnpYurppcQpcN9IjmB2Cj5OIutecGD0Ilk4bTFFqNEBp4hwDMkUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yCPQyW75G+6uY7NwaESrF6KyOZ970pMgDyYF731YCkc=;
 b=Kckv7ec7HePuUCD2JME5VK47qapiHKTibPa/mlbh4Na5VX5XJ5kbbOkWQ4Hjo1NhZtxX4wrYUELTFejUR2GmRnZVz1bLvT0yPZ4O5ssHZ6jWiL+oSAyAemHYQshvNN4T+uiL/VLoWDpU7Q8U/ZUF9DzqEvj+05mSjTnOcWuLEUbtRticsdKiwgfz1eo3O6RKcklrk0GA1kjTIUHFsnNFUVdhRSOqRcAugLVAqR1PFN7CSxJ4hDzElWs6aQWDR61MZGuG2EC2VutkEqylzl/qowewJKq9qQhx2j9NXM3n+FDNXDPHoFHwqe9RumN/+s2G8tFx+USwk5OGRlrcemfS3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yCPQyW75G+6uY7NwaESrF6KyOZ970pMgDyYF731YCkc=;
 b=anQak390hvPwDJ4YRrXe1lWlxvBOXwQxJCagahqgHdCeLTicS2Go6aQvsPDWIUeCtnEau0hvc1iWrJ1GEDc7/rbHc3aBT602njhIy7NSikBb9zbktHd0O/RK9mVqpZqGERYejYaafay4avnimsWK0jvfKqjUjPAvZyRQLa9bjSx3HtsdclQEEkSeNM2mY60VBLshMQoJ5rIC1CB2qv8cZcl9GKRsyEMJoJZ7rYGhiE6D7SGCebHIeV2YmjF3eE8u0tjvOr4VWQr60NtS+yO1/8hYsgoiT0lPucoK0IuYy+9XGMKNVYZQeDYPr+sLIGvG/Ajwk2bPY1D3mqPWv7zEVg==
Received: from BY5PR04CA0028.namprd04.prod.outlook.com (2603:10b6:a03:1d0::38)
 by CH9PR12MB809658.namprd12.prod.outlook.com (2603:10b6:610:314::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:04:27 +0000
Received: from SJ1PEPF00002323.namprd03.prod.outlook.com
 (2603:10b6:a03:1d0:cafe::23) by BY5PR04CA0028.outlook.office365.com
 (2603:10b6:a03:1d0::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:04:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002323.mail.protection.outlook.com (10.167.242.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:04:25 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:04:06 -0800
Received: from tuxedo.docsis.vodafone.cz (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:04:00 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>
Subject: [PATCH net-next v2 00/13] net: Report requester's port ID in FDB notifications
Date: Mon, 30 Nov 2026 14:03:16 +0100
Message-ID: <cover.1796041491.git.petrm@nvidia.com>
X-Mailer: git-send-email 2.56.1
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002323:EE_|CH9PR12MB809658:EE_
X-MS-Office365-Filtering-Correlation-Id: d2855991-09a6-43ff-0075-08df4ee27597
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261021135927099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Eei70T8Ib3rwRZ+ckkYySBBJUyUfvIPk9qma3A2XkCx7W3Tf6HFCaNPb1+RzMokI6Kc8PiigrznHZYzQYDS3AFkPBonyve2a4F5/0l8eJC5B1M1QW3kF6Jtw0G5IW/H0B9XeH/D5efWH6+56HNmK/WYGa6vT+vgW7S7mX0pqfLyE3lCiJgGAx+AHPJODS4q/dWP1o5FGEn/i2fT4KqjapnQg5zwkKystZJ9YVVpDbVPie9Edm43XH83xa6RI0crqSsSc9MbaoKJpnPYn0mk8LsJhB1vMiezKhIxeI+tyMwpXaRF8qfXpUpE7aYi2oUqFrPBOmzeFSNhTHsusm9iUE3595nxeBD9Cs0MbIGxam7WIgVpjbEAS+P+9LiZLX4bJrEoKd694KET1MLhJEq+6x3Sl92o+SD7SercK9RnSRZVzH474g6sm6trfx19qcsMds6Jc4z2EAnJ3rQaH3EX/NrxSbDMvbjg+WuZ51FD6938vKgiwO7imjep7yCm/iNvDjHqtcWZ20qCrjf6OsP7GjJHqwx0fLLoCNXYSt9Mh5CxQNQeGN2J0DLYLRalTXe3UzFfzHJZz9uTFrTU8p7T7nJjJqWUY25lums5KX9HHvdLZqoBhuCAQuihEqqJxqp1WfFacIcs0+CXjSC32CNKF1I6Q3fKoNkmtlmPYfifLk8jdPSMjfI6oelPI0HNGE1PYyejK56gOi7nb++IqHbAtww==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2B95uaPlC6FHrHk+oTF7D36zaUIOvDC1Pn2/EugJLj/y1IQID1xTLaSP9qlu6mvZeN7L4aJ+j4VlekSHD3C5T/MXlG9MDLIBrXoxwW+dNRmTjuNktuXUvOOj7n1dfGfF/Y7U5Bp47LtcL3uKBXz5/mn5f+SNVDqz+gklmEvVICYD6ks0bIw6jy6ZA28ThPvIH4D2xygh2q4UU0xboJpjkipOmPatPcSRqKJ7LxnLTAN8lI0kRZJh0uetRFbirOUZ1krL8zj2XzKjHtmoGhip2VkhGkLkguOR7CbdvGkz/01cPU139JQ4ra0HkHzEhU9yUXhtPszlzS2b++R2/X0D9VRsD3YeRrFrjIjHhnmrX+GdmHKjpvqS2OnHinNhDUdSYCNL0f5QonrVgA7Livq+VJYaoyhwupPgEzvXzZXUh6RIHDXvrOC8mY486KAYn9Yw
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:04:25.1318
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d2855991-09a6-43ff-0075-08df4ee27597
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002323.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR12MB809658

Every netlink message carries a port ID in the nlmsg_pid header field. The
port ID identifies a netlink socket. In a request it is the port ID of the
socket that sent it. When a change that results from a request is
announced to the multicast listeners, the kernel puts the port ID of the
requester in nlmsg_pid of the notification. For changes that the kernel
initiates by itself, such as aging, nlmsg_pid is zero.

This is used by applications that both configure the kernel and listen to
notifications from it. By comparing nlmsg_pid to the port ID of their own
socket, they can tell their own changes apart from those made by someone
else, and ignore the former. Commit 7b8f7a402d4c ("neighbour: fix nlmsg_pid
in notifications") fixed this for IP neighbours, citing quagga as one such
application. Routes and nexthops report the port ID as well.

For FDB entries, the notifications (RTM_NEWNEIGH and RTM_DELNEIGH with the
AF_BRIDGE family) always carry zero, whoever caused them, so applications
that manage FDB cannot do this sort of filtering. Hence this patchset.

The patchset goes through the following steps:

- FDB notifications are generated in two places. The bridge and VXLAN
  drivers send their own from ndo_fdb_add, _del and _del_bulk, but these
  NDOs are not given the port ID of the requester. For other drivers that
  implement ndo_fdb_add / _del, the rtnetlink core sends a default
  notification on their behalf. It has the port ID at hand, but does not
  pass it on.

  The obvious way to get the port ID to the bridge and VXLAN is to add it
  to the NDO prototypes. But ndo_fdb_add and _del already carry many
  arguments, and one more would further complicate the already unwieldy
  prototypes, as well as require adjustments in every driver. Instead, in
  patch #1, convert the prototypes of ndo_fdb_add, _del and _get to take a
  new struct ndo_fdb_parms. ndo_fdb_get already has the port ID, but it
  shares most of its arguments with the other two, so it makes sense to
  treat them alike.

  A dedicated structure has the advantage that both callers and callees
  can refer to individual arguments by name instead of by position. Any
  future additions boil down to a new field in the structure.

  In patch #2, have ndo_dflt_fdb_add and ndo_dflt_fdb_del take the
  structure as well. That simplifies the drivers that use the helper, which
  can now just pass the structure pointer right through.

  In patch #3, move the port ID of ndo_fdb_get from an argument into the
  structure and adjust drivers.

- Now that the structure argument is available to the bridge driver, make
  use of the fact in patch #4. Instead of unpacking the structure fields
  and passing them on one by one, propagate the structure itself further
  into the driver.

  Then in patch #5, propagate the port ID all the way to where bridge
  notifications are generated.

  It is tempting to somehow use the parms structure more extensively in
  VXLAN as well, but VXLAN has its own large set of protocol-specific
  parameters. Passing the structure as such is not going to help that much.
  It looks like VXLAN would ideally need its own VXLAN-specific parms
  structure. But since the complexity damage here is limited to VXLAN,
  leave the status quo and in patch #6, just add the new parameter. The
  patchset is large enough as it is.

- Patch #7 is where the port ID in struct ndo_fdb_parms is initialized from
  the request. With that, notifications that the bridge and VXLAN send as a
  result of adding, replacing and deleting an entry carry the port ID.
  Notifications that are not a result of a request still carry zero.

  Patch #8 then adds the port ID argument to ndo_fdb_del_bulk, which does
  not use the newly-introduced parms structure, and has the bridge and
  VXLAN drivers use the now-available port ID for notifications.

  Finally, patch #9 converts the rtnetlink fallback helper, so that the
  notifications it sends on behalf of drivers that do not emit their own
  carry the port ID as well.

- Patches #10 to #13 add a selftest. Patches #10 to #12 extend the rt-neigh
  spec with attributes needed to build FDB delete requests, add the
  NLM_F_BULK flag to the YNL Python library and add an RtnlNeighFamily
  wrapper to the selftest library. Patch #13 then adds the test itself. The
  test is written in Python with YNL, because the usual shell tools cannot
  show nlmsg_pid.

v2:
- Rebase to address an apply conflict.

Petr Machata (13):
  net: Introduce struct ndo_fdb_parms
  net: Pass struct ndo_fdb_parms to ndo_dflt_fdb_{add, del}()
  net: Pass portid to ndo_fdb_get through the structure
  net: bridge: Pass struct ndo_fdb_parms a bit further
  net: bridge: Pass portid through FDB notifications
  net: vxlan: Pass portid through FDB notifications
  net: rtnetlink: Report port ID in bridge and VXLAN FDB notifications
  net: rtnetlink: Report port ID in bulk FDB delete notifications
  net: rtnetlink: Report port ID in fallback FDB notifications
  netlink: specs: rt-neigh: Extend the delneigh request attributes
  tools: ynl: Add NLM_F_BULK
  selftests: net: lib: py: Add RtnlNeighFamily
  selftests: net: Add a test for port ID in FDB notifications

 Documentation/netlink/specs/rt-neigh.yaml     |   4 +
 drivers/net/ethernet/intel/i40e/i40e_main.c   |  29 +-
 drivers/net/ethernet/intel/ice/ice_main.c     |  43 ++-
 drivers/net/ethernet/intel/igb/igb_main.c     |  14 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  14 +-
 drivers/net/ethernet/mscc/ocelot_net.c        |  19 +-
 .../net/ethernet/qlogic/qlcnic/qlcnic_main.c  |  38 ++-
 drivers/net/macvlan.c                         |  33 +-
 drivers/net/vxlan/vxlan_core.c                | 118 +++----
 drivers/net/vxlan/vxlan_private.h             |   5 +-
 drivers/net/vxlan/vxlan_vnifilter.c           |   6 +-
 include/linux/netdevice.h                     |  43 ++-
 include/linux/rtnetlink.h                     |   9 +-
 net/bridge/br.c                               |   2 +-
 net/bridge/br_fdb.c                           | 177 ++++++-----
 net/bridge/br_netlink.c                       |   4 +-
 net/bridge/br_private.h                       |  20 +-
 net/bridge/br_sysfs_br.c                      |   2 +-
 net/core/rtnetlink.c                          |  98 +++---
 tools/net/ynl/pyynl/lib/ynl.py                |   2 +
 tools/testing/selftests/net/Makefile          |   1 +
 tools/testing/selftests/net/config            |   1 +
 .../selftests/net/fdb_notify_portid.py        | 297 ++++++++++++++++++
 .../testing/selftests/net/lib/py/__init__.py  |   6 +-
 tools/testing/selftests/net/lib/py/ynl.py     |  10 +-
 25 files changed, 669 insertions(+), 326 deletions(-)
 create mode 100755 tools/testing/selftests/net/fdb_notify_portid.py

-- 
2.56.1

