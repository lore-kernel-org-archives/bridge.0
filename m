Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797309302;
	b=k/WAsV6BrmYH2hModc+XtHn1QDkoiOEHXJdHkLPrGTvalvK4y31xiF+zpGY31hH2/hxk
	 MnC8vi9jOLsalh76gQas9EIe9pK8Bm2rkHclKHA+HgSjWsRKHV3MYZb01QIN5ie0ArYK1
	 fnO784RIedVkxtqZtEe85+OaoXaJDVKcOhPcNEGPWeE/q8BF65LhXHZE+S/PKF8rdafuK
	 AieqzEgocl/zXpk3bta1zk7bqK3ruZMV6Hhi5LfZv3kysuxiDTWpsGM+svgZvEml83F2X
	 q3VtBda5JKn1TpCRX80y/mntPUBjyIpvxMUfOZamQNj8dwrHC+ZwfJWKSGBpqKoFXZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309302;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hx1YEP3meBlazB2sv+AsR+GXpuPx4EZaN68TfKOG5eg=;
	b=EKpaJch5H6rUGRjjDgQZA1ELMoU+HiJII0c/tK/cluvKSGsmsdszZzeLu8ukHAYARH2G
	 zX8nz4asbDOsoJPLTppxzMrRSz3X54f2JmMuZ76n1vF2DXRyzrpmiq5zpsdURdnO4Yy76
	 VG0dJ/UqCOZJzAz3ppgUEYkeZw7W7C7iq6oU6MfiIGJDleAlxaIf96VCbyvE2Uivcdkn4
	 VPmvTXB0iOuVTXipbNLRKBB2OXnKojV6jLXaLJ0UwhwxxNZJ1UD23YxPHMC5Z8R7PR76C
	 j3PM8VUYkeQEnKMmm6I0SBiyfCEgAHRDzScPgf5MptH/egkzVRN682QINOFJkljazMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yc6xhRGH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38603606A31D;
	Tue, 15 Dec 2026 04:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yc6xhRGH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797309301;
	b=RNpd+vRO9sx4SKEtCKEby4W5aQofqgwnewErkfCMOD7r/KBYGAnIFvguglBwXU6nufa/
	 noJfacCUZQC+QweP19Toanw43ejwtFk+qq/GOBK6JxmuZgkFCILwBgeCv1GpUFFeuZtdO
	 BLPOjW/KCsSe8oFs4b/mZzsgCWYmqpuQA5k8iIk1f1m6na3ZvX0wIvFRMgQinah4zm0Kv
	 PGcTIdJ5cMXVW7SXZI0+CClEgwp02wCRoZ7minEeCfiwqubS+3j1fiXD2ZX6mA9JKQd7B
	 2N8yS5B0NAQRqFqS+c8ro2BL5O744Y0lwvh1EM7OU1nBz6qB74JmHAlGNymhaZy3rqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797309301;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hx1YEP3meBlazB2sv+AsR+GXpuPx4EZaN68TfKOG5eg=;
	b=oDP8tsV8rtlmRvXPQ0WkXX736NVt2AfGec43LTQypE+pZuwTwGhhOmORLPaoCX+Ajt7D
	 XsfuLTnVFS+jRhlqjffNb+y5AJLUIKH58RC1E3ymrNx0sQSHF5Tikm+JwnrLzXTSNsxBR
	 Wg+pEMIwktJJ99C6Tbqd1tgolOmpPTxqMQTyj9FKYVZO38DJC8chg3lWlRf1MktEgqNli
	 wxUHNjbal8LvnlabufknMP7vysynNrg4sXrltsoBiaUQxeMCOoFAAVwy+qK2LKvKX7zjq
	 Q6+4+oYuqPBULEwUwE1bQhHDK2Xyi11MrJ/NJyUFpJdixpKS9E9MikJRTnUnE5Lw6/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2DBA11F00936;
	Tue, 15 Dec 2026 04:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309301;
	bh=Hx1YEP3meBlazB2sv+AsR+GXpuPx4EZaN68TfKOG5eg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Yc6xhRGHe6NnGOkEY+tcvz8dBAkL3Otfmt+yBR3PVrMXbiXYL87JsYb4qug9eAVoQ
	 KaMejelgiiPBwJ/tfxYebTGyhpm3YLmM1qJLCce9bN9NpyJjjziyN5IWuTjVjDnPZX
	 1hCOEeSClXO7LwvzLp6mKYVWf4zfRVxjrYam/5CC2IBXf6mCSfQws8N6zdnxT4zLMk
	 RHrL+h87EFtewDvFuU4X/xjpQ6rZgxOR52HYz6d8ZHIDapfAb7ccqqFm04yPHm/LFH
	 Z3WsTErkY2roWcTwvWebEisfjru5cKdjRg5nwsko7AhaCZ/ra+HuM0lPVhHDFJRKY6
	 mUwvW7d3iodMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B17B553F73;
	Tue, 15 Dec 2026 04:35:00 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Tue, 15 Dec 2026 04:35:01 +0000
Subject: [PATCH net] net: bridge: switchdev: remove an FDB entry the user
 makes dynamic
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
Message-Id: <20261215-br-fdb-dynamic-v1-1-ef29044e513f@wizle.tech>
X-B4-Tracking: v=1; b=H4sIAHTDIGsC/yWMQQ6CMBBFr0Jm7SS0RYxexbiYtoOMCaNp0UgId
 6fV5Xv5/62QOQlnuDQrJP5IlqcWMIcGwkh6Z5RYGGxre2PNEX3CIXqMi9IkAduT66Nz3bljgnJ
 6JR7k+wteQXmG21/mt39wmGuqzjxlLinSMFZVhjiRKGzbDj0sr2GSAAAA
X-Change-ID: 20261215-br-fdb-dynamic-0736d33494ea
To: Nikolay Aleksandrov <razor@blackwall.org>, 
 Ido Schimmel <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Jesse Brandeburg <jbrandeb@kernel.org>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: bridge@lists.linux.dev, netdev@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797309300; l=3043;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=UHGxzdJTM3JkLoquDgzOfEq3FxlPAjN6NV6oK9aMCDY=;
 b=B32+cu66f9aQzEL8yCBpGN4I3NvuxNllt/NQuupFt5/MgKflZUoCsvAUrqRS89IzOjYEMqKdB
 prIs4PYWdG6CcaZqO5/Cz76qvU8T35P4WFY1/6c7P0KT6fgU9F8Cnlj
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

Since commit 927cdea5d209 ("net: bridge: switchdev: don't notify FDB
entries with "master dynamic""), switchdev is not notified of an FDB
entry that the user added as dynamic. The user can also turn an entry
that switchdev holds into such an entry:

  bridge fdb replace $mac dev $port vlan $vid master static
  bridge fdb replace $mac dev $port vlan $vid master dynamic

The second command clears BR_FDB_STATIC, and from then on switchdev is
told neither of the change nor of the deletion of the entry when it ages
out. The driver keeps the static entry it was given, and the bridge
keeps reporting the entry as offloaded. On a locked port, the switch
keeps forwarding frames from that address after the bridge has
forgotten it.

Notify switchdev of the deletion before an existing entry becomes a
dynamic entry added by the user, as br_fdb_update() does before an
entry moves to another port, and clear its offloaded flag.

Tested on 6.18 with an RTL9301 switch and the out-of-tree realtek DSA
driver of OpenWrt: after the replace with "master dynamic", the switch
no longer holds the address, and the bridge entry is not reported as
offloaded. Not tested on other switchdev drivers.

The cause was traced, and the change and this message were written,
with an AI coding assistant (Claude Opus 5.5), which also ran the test
above.

Fixes: 927cdea5d209 ("net: bridge: switchdev: don't notify FDB entries with "master dynamic"")
Link: https://github.com/openwrt/openwrt/pull/27135#discussion_r4816632623
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
A copy of this patch sent on 2026-12-06 went out through a mail relay that
kernel.org refuses, so it never reached the lists; some of you may have
received it directly. It is unchanged apart from being rebased.
---
 net/bridge/br_fdb.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/net/bridge/br_fdb.c b/net/bridge/br_fdb.c
index b601245ad923..d73478c6942d 100644
--- a/net/bridge/br_fdb.c
+++ b/net/bridge/br_fdb.c
@@ -1262,8 +1262,19 @@ static int fdb_add_entry(struct net_bridge *br, struct net_bridge_dst dst,
 		if (flags & NLM_F_EXCL)
 			return -EEXIST;
 
+		/* Switchdev is not notified of a dynamic entry added by the
+		 * user, so remove what it holds before the entry becomes one.
+		 */
+		if (!(state & (NUD_PERMANENT | NUD_NOARP)) &&
+		    !test_bit(BR_FDB_ADDED_BY_EXT_LEARN, &fdb->flags)) {
+			br_switchdev_fdb_notify(br, fdb, RTM_DELNEIGH);
+			if (test_and_clear_bit(BR_FDB_OFFLOADED, &fdb->flags))
+				modified = true;
+		}
+
 		old_dst = br_fdb_dst_read(fdb);
-		modified = fdb_update_dst(fdb, old_dst, dst);
+		if (fdb_update_dst(fdb, old_dst, dst))
+			modified = true;
 
 		set_bit(BR_FDB_ADDED_BY_USER, &fdb->flags);
 		if (test_and_clear_bit(BR_FDB_DYNAMIC_LEARNED, &fdb->flags))

---
base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
change-id: 20261215-br-fdb-dynamic-0736d33494ea

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


