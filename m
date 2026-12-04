Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388280;
	b=2AxMGerpbxCAWCKJhdSe4VrWG2bwKoOySrrxuMaJX+XVlea/oIs2dY+X/+YKSjxQKC6d
	 B/f2WMDbvLw+z5R24hYbLaUuOENUGD+lzrOKA8W7LKNL+WF0YL8+1oJ87xXhjvxIWnijS
	 IFibgnpK21ISAEnXmPScQgZ+6TNFvWE2mOCybmgz0NE95LDGkE+tgikI/xGSG71+msDpQ
	 jhimHdVWOPPSo4aoXeveSLxrg+NJKxCx2a1c9kUh8yfRVrnTiRt2GgEiNQCDULweiK5qj
	 4Z0ez+ggLJOloxIl+aFS60altZ1eWm4aUapOuzED0ZA05wjCXFxEx3V736p5hzlTo+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388280;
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
	bh=3qwBy5vhAbDzjwTviIYjHgVWcRnmbeaxp7ZFVXq3QoI=;
	b=jCxR7lHK4poLDJCmciwnt4bxbMEWOoB/P4VER2ugtQ9MDBo+SMoXQByUI0hekgyVx5IH
	 D98kGHr2LtllIfgQvMktldDm0pGtMOgMQeL7D/xzwXQvrR90tzY1bxBZylZ3BXShC2RSp
	 80jlyZH2RmxuPZ4lmU+jyLz7dxN9Kl2N/WJBb/wJkkTtsGag267e/fOd0lzIb8QV3opT/
	 vXYH3Z9r27/mv1WK3cG+Lrmhern/2tLNr0ThMg/R/B6CuMz+QdTS/9vmK1YQdlIKQeJ6X
	 6NzF/ORMC20MLZ3kPq+HIJSo2rwDg1CPZRU0q1vVOsM6Oh+vFA2ZQlkkIfBl0eZinMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="hz8oN/jl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.8
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010008.outbound.protection.outlook.com [52.101.61.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E71D606A32C
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 12:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E71D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hz8oN/jl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iGeaRBtazHvl9gX4A5fmJE2IVSxx5NXPXHHXOMoANPyJ/AP20ewzvARalQNmxdDIHov4RydxBaBF3JUK4Xw8JLPSU0bJ6HYP2iWpTmX6o6XSN4BNTTnb1hovpCm81wrRWWdzetSxt2CFvABM1to6iBl4Pq0mlNssqpZSzm3BjT/HcKYBUWdaTFtHEEwv5sBxDOyYBwXprjpzpUtFku6qESsllydT3CjOm8iGLEIquWwgjV6X80Lhx4lSBzlegP0RSe2xBNIPqbS16DAmbEV0adKKfz5WqCZEh7bn9XdiyWCv5+WWRQ24YpyD+LMFyuUzGIs1nbUA6aH4W3yGP1zJMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3qwBy5vhAbDzjwTviIYjHgVWcRnmbeaxp7ZFVXq3QoI=;
 b=ZQ28TPhJC0ANRoRpggoGyZMf+76mislhg/FoNFpA6EQ/VIbevsZbH6UxebmDsyRda1+2yh7AzKKDCRS3PBszs+k9fWTTMW5u3MQYuI/9wG3cVvPzttNOAP0pDGjmI/h+Y0AZJjhqTC+UwyecTAw4TiZpGaWpIRkuWXPQxFjDgHhqRU1iduGxExIvWqBJcJEIB5mxhG0soAa3VF3IHuGyZvtlFo2zMqAHZMqA4+StpwC5ZZO7Psl39mEx0SPYnRmpG8gH0vNSzF4ARmmN2D1V9oMCrrkZOVzT5Jgpu/qoR8Z6OnWtoRqJRDELF9o4Yq7yFKx+Fc4xeVx0XZGaIRUGPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3qwBy5vhAbDzjwTviIYjHgVWcRnmbeaxp7ZFVXq3QoI=;
 b=hz8oN/jlc9HcqYO0CK8h4WMZmJoAIF7lUno2jhb/ecgOem1OoJr44fN0wjf0LDVFFOLdloslnSWCp3bBbOxmZDqQ5jHyrKSwGmTQnjEUB1GI6zHZ2PPIE5dMI1cATP7FWJ5UWcjr52/yhYi2o+qRq0MgCDJ1iWo6jUVocZkTSH92OI3VrLt418GsezbroklD9MQeyvTxMZu6EXDwd/cCAVGU93GtfaK2UWRM9x8t2KDVPbxBIBQZKhMquHpI4F02AupN9kLYAEzXlwKSBePzPIk9IjIkEVuIqDNwpy3neI54qczX3Ia6v+jUYdaYOiIlhvOR7YyaKhJX9gjG0smkkg==
Received: from BN9PR03CA0270.namprd03.prod.outlook.com (2603:10b6:408:ff::35)
 by SA1PR12MB8985.namprd12.prod.outlook.com (2603:10b6:806:377::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 12:44:32 +0000
Received: from BN5PEPF0004698E.namprd02.prod.outlook.com
 (2603:10b6:408:ff:cafe::ad) by BN9PR03CA0270.outlook.office365.com
 (2603:10b6:408:ff::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:44:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698E.mail.protection.outlook.com (10.167.245.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:44:32 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:44:13 -0800
Received: from tuxedo.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:44:08 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>
Subject: [PATCH net-next v3 00/13] net: Report requester's port ID in FDB notifications
Date: Fri, 4 Dec 2026 13:43:43 +0100
Message-ID: <cover.1796387296.git.petrm@nvidia.com>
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
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698E:EE_|SA1PR12MB8985:EE_
X-MS-Office365-Filtering-Correlation-Id: fca1ed45-478d-4f11-1f4d-08df5204582a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|18002099003|6133799003|261009223027099003|3023799007|56012099006|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261022115727099003|261021123027099003|261021135927099003|261022113327099003|261022075727099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ePGqHXpuRQuwGPUWd6RiGNhXqTd3Xx5PSAhok3pfBa88uPyKxUQ5yrdPKNgukMVvMnEjPg4pjaMNglTtpP+N6oQkE6fN5fMydG8T+p333ZDemKmS4KnkWWBC+01Q+fEF40qMqvfoR6eHSU+fBvH7Pn8zV4ohT3saC6tYBrlHGmxImBm0hESdAChQ9h1FmJ8CmP4bN+hWEOHuPghdkVwtsYukUfT18DW+0YWQP1kYITLrvmisyPZ70WiYQo3MpVSlJNrF6UL9E3kn00gbePamvFwculmnXl387vGrDrUvWL7ci1Jvo3bb5k15OU8BYkXfvapfMUP6BQxElKDvv/R5dSHmBcluK72RM1sXBS6LYVWCy6X0/msR5iCT9K+p7VCc8ZFF7aXhmjLwigf2McJ2RbpfKat79HcQsx7UcNH83CReJUA4H1BI9ZzzwyUd9O3aTnCypa2GpLma6AZPz0ZxnjDrcfQcT2v8Ryrz+RFI6TW0ROXs2SGTP31ViAAlUEcbxNB7sdP5yiR3OPHm5PGc1kZBvaIiC0PH6btTnOh5GKJKz4ah+M4f1zNcuuCG0KC18Gu3b/0R0bB8um8nFKIstqT5/r72qWwo5G/fQIXDg3z8a3PymGUZO06NB8GQctcL7UoMs9cJzkCh9lyt37ty3VG3fRGJi0PTc/ZlBzbk9yrgr7PZaYj8wqmo5e+xyHPKlpFIon9Ra8OCHJMCVTlPYQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(6133799003)(261009223027099003)(3023799007)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022115727099003)(261021123027099003)(261021135927099003)(261022113327099003)(261022075727099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RydLkZszVwgiwT7J8kzgsJ22mJwtLF5PuBQdZwaZWH2kVZjE8yAPPvhg5HhIMmqrDbui2+hJj00FduxAnyWSK9k4urs1EClNkkariXPSvID+rHIsabxRw+uWoBDD9rNcxp1fcVc7DDsgH2ozm79i1in4cP2Q2jXPo74FraKzO9U1B5qOwjD7/iPWOkxo5rrN7gZ9V97uwXtf5I02faVompkIIbeXkxYQOWjhItvPhTxJPYh/ln9MbVi0ZzCk/rsKMoILw20/F7x0NaPjwZipvkYl4Ujhd4r497F3zWe+OzvsF43bsXt0h4AVyHxCDuzEEb4cHHuAT0bhhT91CUqNXJmA2PnAB7NX1igGH5/2YmV4fFwyZWWvvBeKtgbDfvtrDK5HfdrEDHf3YD9rOK5MBvsVsdQa2577W7kpj+xqvQ+7uEcC7bHtj15egwmB45uU
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:44:32.0669
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fca1ed45-478d-4f11-1f4d-08df5204582a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF0004698E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8985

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

v3:
- Rebase to address an apply conflict. While at it, fix a sashiko citation:
- Patch #13:
    - Close the sockets explicitly: register YnlFamily.close() with
      defer() in Env._socket(), and do the same for the raw socket.
      Retain the pre-existing R-b and A-b for the fix.

v2:
- Rebase to address an apply conflict.

Petr Machata (13):
  net: Introduce struct ndo_fdb_parms
  net: Pass struct ndo_fdb_parms to ndo_dflt_fdb_{add,del}()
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
 net/bridge/br_fdb.c                           | 177 +++++-----
 net/bridge/br_netlink.c                       |   4 +-
 net/bridge/br_private.h                       |  20 +-
 net/bridge/br_sysfs_br.c                      |   2 +-
 net/core/rtnetlink.c                          |  98 +++---
 tools/net/ynl/pyynl/lib/ynl.py                |   2 +
 tools/testing/selftests/net/Makefile          |   1 +
 tools/testing/selftests/net/config            |   1 +
 .../selftests/net/fdb_notify_portid.py        | 301 ++++++++++++++++++
 .../testing/selftests/net/lib/py/__init__.py  |   6 +-
 tools/testing/selftests/net/lib/py/ynl.py     |  10 +-
 25 files changed, 673 insertions(+), 326 deletions(-)
 create mode 100755 tools/testing/selftests/net/fdb_notify_portid.py

-- 
2.56.1

