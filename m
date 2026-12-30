Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652946;
	b=KwSSBb35FJ+KQKKYgK8W/px2o9NN5f7TQEOZRf7DhPdzUgzNUeW9kYua7g4kps0+l7ih
	 CiAb0mWZ8tZgwgqTaSuHeIwtCeNq83LhaL1RbsgtAGBgUEMvIVr1BatTvICC8W21rLQda
	 BpqLaESpQFqv84nJTOUYSGXdIC/C/O+ElskDYg/xZM5x+1fk52f8+OrsNyBLLoqtvXWdF
	 fZ7MnSFlH/wnmgr2RasYpv9c49QjESruHqY3Eca8v474dGpd5MDDFxXi8XbHBpyoW+BjX
	 +4SuvrZ3fegKQxj8/1rer2/McB2VUTZ3V6S/iJt2R3OmQ1jLvNPtrfULpiwJUvuNIdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652946;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2Bdf3OQJK6zH9LHxzZBpzJWBdH11RuZF1zJcqyCYFkg=;
	b=q9/ftX45+mUkUr8pB3SbFKLVE0KF0fS6iMLelmwKSruHE3dDViAwlUlAPXLjt9Wx0SY+
	 QkDG7MIUZSUhtP5jU43LhIOF26Z3aa5No8ZOJ0mRoHngy2sqPm/HVJFXwhr2cBzbQCn4S
	 DoFWJiII6WDEvsSZtbSx4TGCVbt0p01rC6w8rwEWJfrBtC5DjAHoTA3MPnJnWqt8MtELT
	 iD5AbuqxcGAeMOQDaTrCd+9hg2dQLge47LQzjsIK0A26TM7tn21vHqV91+R7DWjdHHiyI
	 J67JUzyGc9GG/jD3k6ATjFv7s7fDy6p0V1O9xvAbXUsfj9lpkIaPzS9rpa5brefbhoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNrS1sZ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4067A606A697;
	Wed, 30 Dec 2026 17:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNrS1sZ0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798652946;
	b=IhVL5c9NgksBOYYKNf4KCYOjlJqYHgbP6aPSW8+EPDS46GqMoDc/5Pj8twItDoJZL/PD
	 gl2dVkDfTXgqNhkHeSAzyOEcj1bGdmPf4WdmEiKU0MzBsMJvqxX41AJz9BAF+sdq9Se2j
	 +II1VuaHH0qvqhxao2ei0xmyyqEd/MzeR3QmhMKH+A7ZxYimB9z0mUDnq7zoTZJZv5iHH
	 8ZsYq8gO0TYb4KtaT0ZLB3KHzpyc/hFimQAfujdIOyuT/LHYJGujRG3JqX7qrviSrDv29
	 +f0E7dIlfz3IM01ek2dNKWst3Rd4kK5JZB398fHaWXhM6xbDlpn/UnO+ZXEO33PkG7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798652946;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2Bdf3OQJK6zH9LHxzZBpzJWBdH11RuZF1zJcqyCYFkg=;
	b=HUxDjZnWeyTK1tiOR3XtMEPcPH0c2oIM1PbW7h8CKW+Fm4YInkzz/YGgLz3rL/tK5j3q
	 hDObVYfA3bWLdqfXyEg/vr4df2g+nruZC+R37WpThnLibO/SVEdPUKP2s+rS9qPgeA9e8
	 qoVBxEtzxR0XenYOxaW0OlBT/V1ZqzlfW2cRFoOE0163DjJDDydy3OqU37Ua1KVUP+Q0f
	 yxS56j5z6mDEDad1b4SEnFD/zrFLcAHWpFEK+i4zIpFssbGQ99vLoIlP4XwxodmWxiMiv
	 YSAnZQf9/3E0p3yArcAYajBkThuZQodGu3niSWuzO1m1gPHg+jBwU21YK/rNmZLhKzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 995851F000C2;
	Wed, 30 Dec 2026 17:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652946;
	bh=2Bdf3OQJK6zH9LHxzZBpzJWBdH11RuZF1zJcqyCYFkg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oNrS1sZ0h73L/Wma/ge3VAoMnnienkz7GXEQSWctZvg7s/W3W+irbMZ/fGw1Gp76S
	 y7nMdcRDe0cr2ycymCkbbiqwi7XAJUDkbA9lKSmlfoiObMMaLYswMDvMgKeL8k+F9d
	 kpF0sWhUORm2XSAFLoid2kjPUZ303DNJVAqjb8RGgBOMzDmaAEsq6U91o4WaOamWi1
	 uMbAoaerCi3txOV5imj3sKzNr8sJ4mc8+61alC8GxHSoqhGLrkIzqJB44Sfp9gxg14
	 PVRsmIPin6O2con85oRNRI5CuyAPf2FLEBggOT5F4yotCf940X+Ix6OAMAIPx3Kt+q
	 aoKUc+66OwynQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED7E658BEF;
	Wed, 30 Dec 2026 17:49:04 +0000 (UTC)
From: Zeng Wenzheng via B4 Relay <devnull+zengwenzheng.ncti-gba.cn@kernel.org>
Date: Thu, 31 Dec 2026 01:49:01 +0800
Subject: [PATCH net] net: bridge: use RTM_NEWLINK for VLAN membership
 notifications
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-bridge-vlan-notify-v1-1-f6ec739fe2cd@ncti-gba.cn>
X-B4-Tracking: v=1; b=H4sIAAxENWsC/yWMQQrCMBBFr1JmbaBJQMWriItJMrEjOpUkFqX07
 k50+R7/vxUqFaYKp2GFQgtXnkXB7gaIE8qVDCdlcKPbW+etCYWT2uWOYmRunD8m2YMPGTEd/Qh
 6fBbK/P5FzyDU4PKX9RVuFFvP9VnASppDiVNXD2SBbfsCNkmReZIAAAA=
X-Change-ID: 20261231-bridge-vlan-notify-d173bfaad830
To: idosch@nvidia.com, razor@blackwall.org, netdev@vger.kernel.org
Cc: horms@kernel.org, teel4res@gmail.com, pabeni@redhat.com, 
 kuba@kernel.org, davem@davemloft.net, edumazet@kernel.org, 
 bridge@lists.linux.dev, willemb@google.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798652943; l=2119;
 i=zengwenzheng@ncti-gba.cn; s=nctigba01; h=from:subject:message-id;
 bh=rb0+zZ3A2Ex5CYqXM3xU9I9VyyzMt8Q8tQU9jM+Z2sw=;
 b=hmUXw7duUF4DMGXLPal65j1sBgHwDqMu+I/AkVfLy9vwoK2m0lDHgR4C+YbySBzj+QFCzzpbc
 8JC34AW8zq5BPp49qcavOPxYf6IZO21uw805E7Ylrh7hkc72xRHxYe6
X-Developer-Key: i=zengwenzheng@ncti-gba.cn; a=ed25519;
 pk=mzZOBwIIcXrlIx91GE+d+0VlVsFSE6X9j6CF09cRh+8=
X-Endpoint-Received: by B4 Relay for zengwenzheng@ncti-gba.cn/nctigba01
 with auth_id=2044
X-Original-From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
Reply-To: zengwenzheng@ncti-gba.cn
Content-Transfer-Encoding: 7bit

From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>

Cheng Yongkang reported that adding a VLAN with RTM_NEWVLAN sends
RTM_SETLINK to RTNLGRP_LINK listeners. Removing it with RTM_DELVLAN
sends RTM_DELLINK even though the port is still present. Both events
also lack IFLA_PROTINFO because br_fill_ifinfo() only includes it
for RTM_NEWLINK on a port.

br_vlan_rtm_process_one() maps the VLAN command to a link operation
for br_process_vlan_info() and reuses it as the notification type.
Keep the mapping for the operation, but notify listeners with
RTM_NEWLINK, as br_setlink() and br_dellink() already do.

The report described a multi-agent workflow and QEMU testing.
To reproduce, attach a dummy port to a bridge, listen on RTMGRP_LINK
and add and remove VLAN 123 on the port using the VLAN API.
On x86_64 and arm64 QEMU guests, both operations now emit one
RTM_NEWLINK with IFLA_PROTINFO. Repeating the add emits no event.
The legacy link API still behaves the same. The test used a standalone
rtnetlink client, without kernel instrumentation or error injection.
Kernel selftests were not run.

Developed with assistance from OpenAI Codex.

Fixes: f26b296585dc ("net: bridge: vlan: add new rtm message support")
Reported-by: Cheng Yongkang <teel4res@gmail.com>
Closes: https://lore.kernel.org/r/20261022091618.3651826-1-teel4res@gmail.com/
Signed-off-by: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
---
net: bridge: use RTM_NEWLINK for VLAN membership notifications
---
 net/bridge/br_vlan.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/bridge/br_vlan.c b/net/bridge/br_vlan.c
index f88b8c0d4da0..ecc8854d7baa 100644
--- a/net/bridge/br_vlan.c
+++ b/net/bridge/br_vlan.c
@@ -2295,7 +2295,7 @@ static int br_vlan_rtm_process_one(struct net_device *dev,
 
 		/* notify first if anything changed */
 		if (changed)
-			br_ifinfo_notify(cmdmap, br, p);
+			br_ifinfo_notify(RTM_NEWLINK, br, p);
 
 		if (err)
 			return err;

---
base-commit: 6fd6541e74a6a6b6e5d5683230fd2df8d6eefaff
change-id: 20261231-bridge-vlan-notify-d173bfaad830

Best regards,
--  
Zeng Wenzheng <zengwenzheng@ncti-gba.cn>


