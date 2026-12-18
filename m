Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579221;
	b=r7SjOCoReijJdRAPOcxYHyHch2ebVxSn6W6kY+eDZ31F5WPtwaQ+HH7PYRVVPR6FKqE8
	 pF6Md+VTinSVMifqV7Fz80XzIipZ1JUoZkzbdba6oE4eBISovhTxf8mEjFF6/gm3S/4ar
	 +Ev4Hr1WNsL7cUCGSHdBe4WpgnllG1IgjNmDsjUQcHCAXAd5H0PqSAgkmfn5rIUlGLUPj
	 XnnIS6jIOHMDEPQK+1DhU2KRzHMbE+wEUAOUK82+gxixM5sBdm73h3vMfvG/JZKfa/94z
	 yGOJzax4o0NHnwMaoZQNrk5uAYNG8NtXnnj8Ei0gG4q+RYIz/MgPAJ3AjEvlzDddUbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579221;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UyGhiMV/kaDhX72JLQ5m0mDoHP1JVSXWPRE9D/8eTmI=;
	b=0OK54SZ8H3pNIk2AumzuS3J+W6BXVcYz4lwHoi2QHDEFxrsPeGSdwq6+38SwDCYDU46y
	 k8nASFE3oAyM0pi1n0GpyMcG+oJdKr6JFRSs1cwXOoAVjlahkvYWTPu+Q82uIE3B2TVDi
	 CcZ5bSOJv5S5i9XR7OdndCltEcVKxAdKXAb7ISo5Qr0RhCsp7y55lkFjuztalvXs6TbPp
	 qlzn/EhMQFM+J9YENfXaMLYLi+7uKgTWc9nYydVkkEMdgdJ+cJEb696Jw8eZ8s4Rl5+Vp
	 jejkk+ct/qliqvCYpRjpWJV+3unyYJY5b8Kuwxd8d/N91dXAiqHHiX2RZ3vXfmdTYKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuTjpF2p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF74E606A32E;
	Fri, 18 Dec 2026 07:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuTjpF2p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797579221;
	b=IBDZrUBSDLScT54ec3O8QKcCL72PCeyJxejDz1W+ijZID+nfvT1DjLS3qvy1KSRg5L17
	 q3SheeNFHPM8uvX942dKcKL6mdmWsTHt3fGvR+axEIG+sXhakAFk1wije0DyTfVforjHP
	 c/MPf8ldO8GmQGzxMWTIQxBESLHb5aN4OcvLGaCIVvSIEbtHx+ansxX3awv0qpFHREddL
	 BXlcc+Ygblx1ZlbYjKu9DByvrIcgMLFam824pi6N6wIS+bpXGw5REVVoFm4GlcmI50nYy
	 /aN74MIBKSyv7xpAvQJidPCUgGghPjW9lnLBSpD89Be1jgqKQHZ0szpX9dUPLeAGM7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797579221;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UyGhiMV/kaDhX72JLQ5m0mDoHP1JVSXWPRE9D/8eTmI=;
	b=BZQhbcdrS2AM5EQ6Y2GzgvBbLkapB6GXEXLl/wWdaLaRIeQni3vuIRJyQo6X5H+ES+mD
	 3ikPWJLPj/rO9wKd4ZDbm85gQoe/HaSR28BpHS3byi+tC2U6nmBct+zs1TLC4hI6ATNKG
	 ozUEe7QJRWs7twbCYNXR8JV8rESutAsOc+W9ldfoQnWOzf4TyN1RtIfa5KEosENaYYvTF
	 CwaV5NDudd/PVPhtPFfK+rU3E1Xvme1JvnwRLmThPwUjl8rgkfQv56WE0LNM82ZLa5Nes
	 xydBZKq+00o2oYDt0tOT1osEPP2P2oNi/fuaiTI+SOqM2iFw2YPqdirfhPjf+OizBXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D75AA1F000D9;
	Fri, 18 Dec 2026 07:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579221;
	bh=UyGhiMV/kaDhX72JLQ5m0mDoHP1JVSXWPRE9D/8eTmI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SuTjpF2pOfklyHGHx6p2vqJKAsaiMC2fGWNxHtGMfYmvGakW97tVY1+0tWjTNvSXE
	 SfSuLm6y5fsir4pgEjdv2krEUCOGBtHthLG/XJF3h1pfcfHtkaOtRaEH5ORc7oV01W
	 Eo2SIuEqJItEazVeQnolBgHQOo1gPplxARBuLw09nb0OCkFSTEMEygTFf1js+s2HBl
	 FUDi/YyHqY2uzyoOu88i36RiQgfOcmkA6b1YWYogsOT3Tg3E4vH259rMq4pHL709Jl
	 sjHnyr8JzGZGCe3+GM+otiVV+08Qu5tO3iKCGtY5P9e5uDcKAWDD0CNi91MvvggOfl
	 7DQXHsko5UFGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6963249667;
	Fri, 18 Dec 2026 07:33:40 +0000 (UTC)
From: huanglicheng via B4 Relay <devnull+a2071264258.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:33:32 +0800
Subject: [PATCH net-next v2] bridge: match the leaving host when shortening
 the group timer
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
Message-Id: <20261218-bridge-m2u-leave-v2-1-2e00a0a3a84f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMvhJGsC/3WNSw6CMBCGr0JmbQ1teMWV9zAs2mGEMVBMWxoM4
 e4WXLv8n98GnhyTh1u2gaPInmebhLpkgIO2PQnukgaVq0oqWQvjuEvupBYxko4kjEFtcmyoqEt
 Is7ejJ6/n5QMsBWFpDdD+Er+YF2E4Ho/uwD7M7nPSozwX/0FRCimKstFVUWlENPd+0jxecZ6g3
 ff9Cx+QEjjMAAAA
X-Change-ID: 20261217-bridge-m2u-leave-bbcab0c8e475
To: Nikolay Aleksandrov <razor@blackwall.org>, 
 Ido Schimmel <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>
Cc: bridge@lists.linux.dev, netdev@vger.kernel.org, 
 huanglicheng <a2071264258@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579219; l=4290;
 i=a2071264258@gmail.com; s=kernel-bridge-20261217;
 h=from:subject:message-id;
 bh=yPf1TuZskRs1GsmshQ+BRxW3czCtBu49dHDSf59nH28=;
 b=jJ68erIKemZHj5woldxSe9IQSmvGx36hpvlQePt0POnXWMS3+7rvA5yuNNBCaomhF8kHQZbgw
 haiH1iMfpEJDM5H79FucDrJuYtpF2AN8O8SDWysBq3xz/9EiI6R+yLh
X-Developer-Key: i=a2071264258@gmail.com; a=ed25519;
 pk=YCxLjS8qhsEAkciqhlYJqmehUp9V13HXprjDzOgjgjE=
X-Endpoint-Received: by B4 Relay for
 a2071264258@gmail.com/kernel-bridge-20261217 with auth_id=1903
X-Original-From: huanglicheng <a2071264258@gmail.com>
Reply-To: a2071264258@gmail.com
Content-Transfer-Encoding: 7bit

From: huanglicheng <a2071264258@gmail.com>

With multicast-to-unicast enabled, a bridge can maintain multiple port
groups for the same multicast group and port, distinguished by source
MAC address.

The final loop in br_multicast_leave_group() only compares the port before
shortening a port group's timer. Unlike the preceding loop, it does not
use br_port_group_equal(). A Leave from one host can therefore shorten
an unrelated host's timer to the last-member interval. Without another
report, that unrelated host loses its membership prematurely.

Use br_port_group_equal() in the final loop as well. This matches the
leaving host when multicast-to-unicast is enabled and preserves the
port-only match when it is disabled.

This was investigated after multicast discovery failures were observed
on a deployed access point. Packet-capture analysis and code inspection
were assisted by a coding agent. A standalone network-namespace/veth
reproducer on Ubuntu kernel 7.0.0-42-generic confirmed that two IGMPv2
members with roughly 600 seconds remaining both fall to roughly two
seconds after only the second member sends a Leave. Both records then
expire. Fast leave was disabled; the bridge was its own querier.

The same reproducer was run in an isolated QEMU VM on net-next with
this fix and without it, using identical kernel configurations. Before
the fix both entries expired. After the fix only A expired, while B's
timer retained its original lifetime (596.38 seconds at the final check).
No kernel modifications or error injection were needed to reproduce the
bug before applying the fix. Kernel selftests were not run. The standalone
reproducer is included in the original report linked below.

The original multicast-to-unicast commit converted the earlier matching
loops to br_port_group_equal(), but left this final loop port-only.

Link: https://lore.kernel.org/netdev/20261217-bridge-m2u-leave-v1-1-458a646acccb@gmail.com/
Fixes: 6db6f0eae605 ("bridge: multicast to unicast")
Signed-off-by: huanglicheng <a2071264258@gmail.com>
---
Changes in v2:
- Target net-next and drop RFC, as suggested by Nikolay Aleksandrov.
- Rebase onto net-next d3b2e59b37b1; no functional code changes from v1.
- Repeat the before/after QEMU reproducer on this net-next base and
  update the testing description.
- Link to v1:
  https://lore.kernel.org/netdev/20261217-bridge-m2u-leave-v1-1-458a646acccb@gmail.com/

Thanks to Nikolay for reviewing v1 and suggesting net-next.

The standalone reproducer is included in v1. Two synthetic IGMPv2 hosts
join the same group through one bridge port with multicast-to-unicast
on and fast leave off. Only A leaves; B does not answer queries.

QEMU results on net-next d3b2e59b37b1, identical kernel configurations:
                            unpatched         patched
  Before A leaves:          599.59, 599.79 s   599.59, 599.79 s
  0.2 s after A leaves:        1.79,   1.79 s   599.38,   1.79 s
  3.2 s after A leaves:      no entries        596.38 s (B remains)

The x86_64 test kernels built with W=1. Kernel selftests were not run.
Both x86_64 allmodconfig and allyesconfig full builds were attempted
with W=1 and GCC 13.3.0, but hit an unrelated -Werror=format-truncation
in the unchanged kernel/locking/lockdep_proc.c:499. The complete
net/bridge/ subtree was separately built with W=1 under both configs.

Codex assisted source inspection, the reproducer, the one-line fix,
validation, and preparation of the commit message and submission.
---
 net/bridge/br_multicast.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/bridge/br_multicast.c b/net/bridge/br_multicast.c
index 907918b31..016ec1dfc 100644
--- a/net/bridge/br_multicast.c
+++ b/net/bridge/br_multicast.c
@@ -3862,7 +3862,7 @@ br_multicast_leave_group(struct net_bridge_mcast *brmctx,
 	for (p = mlock_dereference(mp->ports, brmctx->br);
 	     p != NULL;
 	     p = mlock_dereference(p->next, brmctx->br)) {
-		if (p->key.port != pmctx->port)
+		if (!br_port_group_equal(p, pmctx->port, src))
 			continue;
 
 		if (!hlist_unhashed(&p->mglist) &&

---
base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
change-id: 20261217-bridge-m2u-leave-bbcab0c8e475

Best regards,
--  
huanglicheng <a2071264258@gmail.com>


