Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388347;
	b=O58XyFw1kntTUSHHzMc7I8Cf/XN7yC4dEIVuT8siFp/nn95IhwMplMU2X04vt9OgO0q/
	 9a85wwjoZ38WHf9X1LijFAyrwHNl26E+9teulG2w1y8Z8d+SqG4Nf0oRuEE6ooN58XvcW
	 OaecaPMWD8wMXidRHYpyrbLN9+W+CNnJW61oboKuWvnfYxLUrR4ONhBD9XTa6JO8hJ3t1
	 pWHeg2gVFnjdPgBNX+lvqIyoD967xFhEqpQ+PfRk+ZOAyWahBZ0ZkAycVE37YZWvhnQi0
	 D3g0EhAFoIu2K1/cRYtgmROJR6bjAYtisuplbMwO5i61gTmmiMkqDIWWeo9IHm6k9Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388347;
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
	bh=4KuA7uOFsaa4mwm5xl6IYQQDmWhytF+NjiiiZh4MqoA=;
	b=JNKdzxkZPPpT2+iL3qQMBJGayqW04Hn2Ma6wZqoun889D30uzbwb96+y/Dbn26yiEjWz
	 gwdRDRvOEu4F+fefSPHwhg2mYmWBs28hurXFP9mxR+aQ6fN2XZ4jK2hfeSDqOv0cBrMp5
	 DoDfpmtBJPGMir+vpoiOQTco4wYIadxpO8aF381Qd4Q3KW1YqrU2o0SD2TE0EZiTu/Cyl
	 cUrd8FNir2J/9Feq4QVPMaKl6hHoDzy40j6Fjj5YBUu2uO7j7TqoEDNRTQSuzjKpBAOa3
	 MRugXZqznU2B0x08EjFu0t9oTnhQfFOQJRZUIgFnP4uT5MRlETF4agqTZQk7Kb7qNIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D2hcrfOn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.59
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010059.outbound.protection.outlook.com [52.101.61.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF30606A333
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 12:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF30606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D2hcrfOn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=etDluHGSN4xGQOitO0XVg289PJGtE8gCsk4ydACiOyxq6XTATRBoDt0w6C4HXkWZ2PJhDExg/nZkA+23YpySxRc3fxTtlPEute52jvCTm68ZzwaXgGPczxpZHsTrEeFpfUCzfaSXf17F+VYED9omMJO7KPpgtPnQtfvt8qj2E7yQ7NVbBdEXYQtJHGD6TY7t5sSNW1UEllPISkAYBsJj/efWolyrieRf/Pmj2+xPhjtirIZjigxS3e3ziCrNgTUPkIRt5hqY7mRSoMESQ1xmZ3O3185lIJga662ODjAiO+Mwwu7J3t3HcueiX6CZ6fvrGj0KxsbCt9d+NGMvzrEsTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4KuA7uOFsaa4mwm5xl6IYQQDmWhytF+NjiiiZh4MqoA=;
 b=Y6WfBRqykHleOPBRoaMAMhP+rQlUo+H/Edq52ipwC8IVwhYk/S+dOSzAWmShsUcirA6lhyu+UwWK6rwITcJSWHTwv+iZk/gha14ZXeWmBDOIoYYbX24Fl2Swr8MLm0FsiuzbDrjbwACzBdAsiZFfr7fgPg3QN8yIruEJrRcTVqbilfjVDzhg0oU/oz2iRnhQM8R/Kk17doX0chiTNCRhAqG+6qoBMwCCrJmTRvdjuyTGiEK5O7Rn54Hzs3deNMMWnHSzOzwA9UcxypZNNBbPHgO0IvhB4vzf8hEfcqgIPClSfcdL1Wx/d0BSZGRGStLwxdnw5vgdM3lSdcX7AJprNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4KuA7uOFsaa4mwm5xl6IYQQDmWhytF+NjiiiZh4MqoA=;
 b=D2hcrfOnZooCc1wMLvy/IkxxaKJuKyu3UAKza2xRtQOaC5ow6C1E1TKcX80nTBQxeIFF5L0fQTZyNdgz6p9J72f6T6Ohu33E/3OrsfLFgECX5Dfv+G5OK2tq+/V8EaVVvsvUEVtTDpItUZ4BVhf8fz+PaPkJkooUvEtmSTPqT/bTkyPT4j2t+L5+ikwsgi9ZSvKbLVUNbBC67OdmS5mHsDWn/XQMy8o0r5soj6HVJzy07NvLLt7bhnM9dvsaYRfh78gSyA6n0AeTYgxlBzbzjGEx6AJ1cGO2mSJIsWBW40+NgQlpjS5ghlEyLJCIeZPD8nWD2hUG1pTT93zGEyKL8w==
Received: from BN9PR03CA0986.namprd03.prod.outlook.com (2603:10b6:408:109::31)
 by CY5PR12MB6035.namprd12.prod.outlook.com (2603:10b6:930:2d::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 12:45:38 +0000
Received: from BN3PEPF00022BCE.namprd03.prod.outlook.com
 (2603:10b6:408:109:cafe::1b) by BN9PR03CA0986.outlook.office365.com
 (2603:10b6:408:109::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Fri, 4
 Dec 2026 12:45:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN3PEPF00022BCE.mail.protection.outlook.com (10.167.248.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:45:37 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:45:22 -0800
Received: from tuxedo.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:45:17 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Shuah Khan <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>
Subject: [PATCH net-next v3 12/13] selftests: net: lib: py: Add RtnlNeighFamily
Date: Fri, 4 Dec 2026 13:43:55 +0100
Message-ID: <8d16d5d46054b0d843c89a658c2b00a254712d24.1796387296.git.petrm@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796387296.git.petrm@nvidia.com>
References: <cover.1796387296.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCE:EE_|CY5PR12MB6035:EE_
X-MS-Office365-Filtering-Correlation-Id: 1747cfed-1af1-4ea5-03bd-08df52047f41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|7416014|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|261026140227099003|56012099006|261021123027099003|261102130727099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GCwLH3b+KWvtiG7BKwm/jcAsS7B8jKwUhT72evFZZug9WXiA7m1osOaZw6p9M8qqa2Izk+0VuWBpBiGl7mID2CCZiv9uYJKH6Zs4vrYPL+S6GtIlIetKkiujVNYEKu7x/0nqThPgNLH+wcehLq2f7pNzNInlmZULWMSjsxRdA/CcD+hgQOw00u6bkXKHHhEIIOVHtPFv67QX0aqwc8Bf28c/XLxmAlF01gatiJunvhOX4YdzOb1NbaRHPS/PHLL2fRm+5PRgFjBP6P5f5bSSh6Qx40DVOpQ/2fPtT4p8VsgBDTgtgQ7zGISGdUzFDqfx4pvCINtg9fWmMqsqiO03jaEMEJuCv+e+UyZeCb3CGjlT/bIKpJdAeQn7Y7H2wAOmx82CJmqVPDV+IgPixj+I0k3hHGs0zHXwtaNYUBWaJN6i9QiD08hLmruVZL77q4solyqx9um6YAk8sZG0RaDvgLtWt1lamz9NbDMcnKsSw/2V7JESWO5/orwjI6EIjJrpBXPL1If6EjIeH2S7SMF9h0XqKAZRqcS6wEDaRrAqfAqha8HxcPKT1r0X2Nuwm6ShvMa7GRXlFUWnX0Qbm6z3Uzla0ORY3ahMsle/3xaHXY3POXOFC6ZJx0wFMpONtFow6megDZV0xk5QHvhOKHduYjQtRXzD5HoHj/B/x0GG2rCnldRXL9vEJSRXEV5LcKCuRqkGhg/T1xqS/va1nkY+GQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261026140227099003)(56012099006)(261021123027099003)(261102130727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xh662QKFuZKQYjokeOosD6kt56gwuhIFil5tXsa6MOQtGrYeCGYUAoapEiBJeYCs3yYkyYI3pFye1anNkUB/mv6WbkD41D/C8OPGeRfQqSI6R0MboYKri9qbLmftwyrsDt3puYA2NdAiL5mCC8HMmS+IaxqSngrCU0kCulxlPZUbrxEQ1rHWOuFub1XOvapZHL1gAFb3O4ocAdQkeILw86tsBsp0w8Ip77wnzZ3Hl9eIZbMqRlWMquKHSFtWqXeHjh4Za/Ugq1BuGJvjQtXXuc11i/DqTeQ0wu8vGF8Yk0NDaKESQ+16lXT/3R6U4w5Gr7bS+Tb/S5lPoMMTgCAVa2H2TlnGNpuQBBmlHxNbHFOayvPpuZdGmAMTlS+3rivlLeUMBApwbviFsW0K8xOBJBkkpZ9wIEUALLbWoLfzMRTKnNl0gc6Fve8InO6XfM38
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:45:37.6395
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1747cfed-1af1-4ea5-03bd-08df52047f41
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BCE.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6035

Add a YnlFamily wrapper for the rt-neigh spec, next to the ones for
rt-link, rt-addr and rt-route, and export it from lib.py.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
CC: Shuah Khan <shuah@kernel.org>
CC: linux-kselftest@vger.kernel.org

 tools/testing/selftests/net/lib/py/__init__.py |  6 ++++--
 tools/testing/selftests/net/lib/py/ynl.py      | 10 +++++++++-
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/__init__.py b/tools/testing/selftests/net/lib/py/__init__.py
index b1696f432c7c..3f7696d06e6f 100644
--- a/tools/testing/selftests/net/lib/py/__init__.py
+++ b/tools/testing/selftests/net/lib/py/__init__.py
@@ -17,7 +17,8 @@ from .utils import CmdExitFailure, fd_read_timeout, cmd, bkg, defer, \
     ctl_file_write, wait_file, tool, tc
 from .bpf import bpf_map_set, bpf_map_dump, bpf_prog_map_ids
 from .ynl import NlError, NlctrlFamily, YnlFamily, \
-    EthtoolFamily, NetdevFamily, RtnlFamily, RtnlAddrFamily, RtnlRouteFamily
+    EthtoolFamily, NetdevFamily, RtnlFamily, RtnlNeighFamily, \
+    RtnlAddrFamily, RtnlRouteFamily
 from .ynl import NetshaperFamily, DevlinkFamily, GtpFamily, PSPFamily, Netlink
 
 __all__ = ["KSRC",
@@ -36,4 +37,5 @@ __all__ = ["KSRC",
            "NetshaperFamily", "DevlinkFamily", "GtpFamily", "PSPFamily",
            "NlError",
            "YnlFamily", "EthtoolFamily", "NetdevFamily", "RtnlFamily",
-           "NlctrlFamily", "RtnlAddrFamily", "RtnlRouteFamily", "Netlink"]
+           "RtnlNeighFamily", "NlctrlFamily", "RtnlAddrFamily",
+           "RtnlRouteFamily", "Netlink"]
diff --git a/tools/testing/selftests/net/lib/py/ynl.py b/tools/testing/selftests/net/lib/py/ynl.py
index 69a6e9d9b390..ac13bf1ff23d 100644
--- a/tools/testing/selftests/net/lib/py/ynl.py
+++ b/tools/testing/selftests/net/lib/py/ynl.py
@@ -29,7 +29,8 @@ except ModuleNotFoundError as e:
 
 __all__ = [
     "NlError", "NlPolicy", "Netlink", "YnlFamily", "SPEC_PATH",
-    "EthtoolFamily", "RtnlFamily", "RtnlAddrFamily", "RtnlRouteFamily",
+    "EthtoolFamily", "RtnlFamily", "RtnlNeighFamily", "RtnlAddrFamily",
+    "RtnlRouteFamily",
     "NetdevFamily", "NetshaperFamily", "NlctrlFamily", "DevlinkFamily",
     "GtpFamily", "PSPFamily",
 ]
@@ -49,6 +50,13 @@ class RtnlFamily(YnlFamily):
         super().__init__((SPEC_PATH / Path('rt-link.yaml')).as_posix(),
                          schema='', recv_size=recv_size)
 
+class RtnlNeighFamily(YnlFamily):
+    """Netlink interface for neighbour messages."""
+    # pylint: disable=too-few-public-methods
+    def __init__(self, recv_size=0):
+        super().__init__((SPEC_PATH / Path('rt-neigh.yaml')).as_posix(),
+                         schema='', recv_size=recv_size)
+
 class RtnlAddrFamily(YnlFamily):
     def __init__(self, recv_size=0):
         super().__init__((SPEC_PATH / Path('rt-addr.yaml')).as_posix(),
-- 
2.56.1

