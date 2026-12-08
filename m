Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763281;
	b=xJx2hDtmnJkMQgKei8wMfOX7VHcaZh2jncCpxVuw+p1fcrRzUzxxuVKXzoO8FGD/8QS3
	 5xIJMqhiGRH8DMHrJxv6gk0idh7nSAK5TbyQMDR2Cidw9XMDqLTi0sp6jdZ+0e9l+u9Sw
	 mFIhshRQbiCbTCb+H9+oBeGMs1kS+/exQgkMeHi8g5TaHQfkv923EzIFtYKmh5o5RHN3e
	 ruJYnlnRoBEnyHO/4wKykpb+VTG/udDab0tx7156G5Zn5HOv4HaPDuF9P5v27ievP6ASY
	 PQ5pXFIcRS5VfzXkfM/A7bUMGE6otIPi5U2Dwpgr50wC4XBsuttSaacdaGUsc/iYSGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VXzg2dNm2WJDn1qKFcaBop2s+KZ0rvIbQ5fBQj/1Pac=;
	b=JvvM6HJy2JOKbAu8HN09o877LC5WmoxzXp4w5ZJ7IjgT4zWMNyVrc0f9nJF5oB9z8l0x
	 x+rnt4W0nWlCpOHFIaAbmA1onHwfcKos4JO7AkPI8X31kHV1bHXratYn7qn+7oQlQO/3Q
	 Rvf+dWYWJTwSfb/t+lAopRUb29WMvDDfhJVHHWeWfe+nyyzYYaXDDtHpJ9L5wu5I8mr26
	 XkaFxOCURTUgyOHsvOKph1kKU/oaiMmk0n3nEZhuIbGMQHmQJ6cNEqddzWjzGJ21D/TMT
	 eXb2evp311JxMrqodZOFQu5uG0j8SJ+1QIWqtlEjwtxcJy4ETI11QgvIXy9EHuzjzww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLfRX5hH;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D32606A32F
	for <bridge@lists.linux.dev>; Tue,  8 Dec 2026 20:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6D32606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLfRX5hH
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55e6287f7ccso1565881cf.2
        for <bridge@lists.linux.dev>; Tue, 08 Dec 2026 12:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763279; x=1797368079; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VXzg2dNm2WJDn1qKFcaBop2s+KZ0rvIbQ5fBQj/1Pac=;
        b=dLfRX5hHEN1lkLilzNQo9yif5E8NjVzSujRLwAA8/KZFyhwPE4w6MPJ5tB7bSKGXN4
         mcrCKGI79Ze/tapwJ9b61HuEXqpIUz8OejTSQoXhb8srvFHBXGeFd6SiClwbAcbkQFE+
         a8tefrV7evpv1fUGPfYbDvQqpSzYjNZaJyw8Ewg+Vwj6OtzHdsL3H0euNjApjSsylX0N
         +nUByfOLs8mH2lUTTRsxjs38/ZvDOrIB++VsUHii47sjwoZZv4991unAkilemwacj0kw
         Ey9YJG7MQdNfAilT1K98Q8yOfnSwYSInPM5fuGg9+Owlh3/laIsMkRZuE/NFldutMfN2
         QvMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763279; x=1797368079;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VXzg2dNm2WJDn1qKFcaBop2s+KZ0rvIbQ5fBQj/1Pac=;
        b=KA8Q+oP6gWce2865VX26awV+xt8ll2aGDq1jjV4b0hA8KgvqrKoXdX6JeBdL4sb4Qb
         1GScd9QV+8spT1bjU8qVtdA11EoNyMzy4aVO7EwuEarydk/UT35l57fpnJPyH0KXpvvO
         SZsjEXeCvTf9q04kCmTH0GogkSwevgReb726f31l/oPqb0GbsiyojJUZ9jNn+UjrpRL8
         LGZbUyKmretNMrVM6i6hjPEgxe7aGt1l1KbuK39GgUEhFLYsgu6Gh93ni7TMkx9vxxFx
         sJsVGeBkk5G9+M7shewzrlvitneTYqqTK56hWYxBfPS7TFeoEsRmwd2Ua3oegUUMl1rZ
         KUoA==
X-Forwarded-Encrypted: i=1; AL+hErFyF3UNGFFumqBdxOr1blROmNqmuGgOpKWwXwm/s8tVJRwWJakqfgCJ4nh2MYjNp25IE/vXcWI=@lists.linux.dev
X-Gm-Message-State: APuU4Z9tVlB7+sRd4RGYx/RWBI7pXVgeGC15ZiE2B2oLGnz+jbUxaz33
	+0/6Ak/R3ybZo63m8QW/3QprQNGML8yudHPwCxn52uTyNqIXMcqJ7YsD
X-Gm-Gg: AZFdTZcISq7IoCYRwAkAnvHAgtiU482YpknEYu9qXry24/pZePZQ5liOwEAFnAkA3cC
	cM8LWhkn9Qll8H5rKxJqqXG0h56KR2tS9bastfbmD/NV/sx09pqLWDkIgRaCYmhAaLXvFzPZy0+
	Cq/6Lz8KfqWMyEBfNVF4u3D3rt1+D1Ox86/HnFqYwUXoQtGpTHjFXuEQokMdJqFQbVlMyppf0Q3
	c11VeTmflZ5sop8K3D29WWe8ZTI69tMvn11iLm9gOsMyjkWB6Sjan4drCweOAY1j7F8Az98FcWj
	LivvD2GZMmE+26aRiWuYKng3Fnvk3WWFkEE5cAjHSpncpZzIiSNKUnu4QN0uKpOKSXtNmvjhaN+
	YAuLgb8vP+wq5oqM23Nop+dwtOqO5bqIZf5h3YrLwpTF/1+repJzfB0R1Lp00k5waVnDc7AEzcG
	RDUJStUH2UbmN+jCsz5Pqzd5rAmKk/Rik3PQvnPgUL9kdeO0XJ3QmbF27vhM+AykYl2EfHY4hkS
	M5FLmCyIud8P1lrYcYX4hfrk8ACfLO7YhTy6Hc1IjVU+ZmIKdt1Kytw2p56mvjiSeexJ7cPjV8r
	N0d6WlWEOdZYSOeHqiAtIqqlwgYU0KqAr7eTjdReS1Y5Awq3BHZmsZE=
X-Received: by 2002:ac8:5d04:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-55e7da7cc9amr3778101cf.71.1796763279503;
        Tue, 08 Dec 2026 12:54:39 -0800 (PST)
Received: from i4-l-hqh5357-03.ad.psu.edu ([130.203.139.71])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c315f6ebsm3493086d6.27.2026.12.08.12.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:54:38 -0800 (PST)
From: Dingisoul <dingiso.kernel@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Dingisoul <dingiso.kernel@gmail.com>
Subject: [PATCH net-next] net: bridge: hand the untagged skb back from br_allowed_ingress()
Date: Tue,  8 Dec 2026 15:54:32 -0500
Message-ID: <20261208205432.4092884-1-dingiso.kernel@gmail.com>
X-Mailer: git-send-email 2.43.0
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

__allowed_ingress() calls skb_vlan_untag() for frames that carry an
in-band VLAN tag. skb_vlan_untag() goes through skb_share_check(), which
clones a shared skb and consumes the original. However, the caller keeps
using the original skb, whose reference has already been dropped.

  BUG: KASAN: slab-use-after-free in sk_skb_reason_drop
  Write of size 4 at addr ffff888023b21edc by task kpktgend_0/8176
  Call Trace:
   sk_skb_reason_drop
   pktgen_thread_worker
   kthread
  Freed by task 8176:
   kmem_cache_free
   dummy_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   br_dev_queue_push_xmit
   br_forward_finish
   __br_forward
   br_flood
   br_dev_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   pktgen_thread_worker

Pass the skb by reference through br_allowed_ingress() and
__allowed_ingress().

Tested on net-next with the reproducer from the report linked below.

Fixes: 12464bb8de02 ("bridge: Fix inabillity to retrieve vlan tags when tx offload is disabled")
Link: https://lore.kernel.org/all/20261208004820.3727920-1-dingiso.kernel@gmail.com/
Signed-off-by: Dingisoul <dingiso.kernel@gmail.com>
---
 net/bridge/br_device.c  |  2 +-
 net/bridge/br_input.c   |  2 +-
 net/bridge/br_private.h |  4 ++--
 net/bridge/br_vlan.c    | 10 ++++++----
 4 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/net/bridge/br_device.c b/net/bridge/br_device.c
index 0a1ce9e59..07e188333 100644
--- a/net/bridge/br_device.c
+++ b/net/bridge/br_device.c
@@ -65,7 +65,7 @@ netdev_tx_t br_dev_xmit(struct sk_buff *skb, struct net_device *dev)
 	skb_reset_mac_header(skb);
 	skb_pull(skb, ETH_HLEN);
 
-	if (!br_allowed_ingress(br, br_vlan_group_rcu(br), skb, &state,
+	if (!br_allowed_ingress(br, br_vlan_group_rcu(br), &skb, &state,
 				&vlan))
 		goto out;
 	vid = vlan ? vlan->vid : 0;
diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
index b5bd9d680..74f8436dd 100644
--- a/net/bridge/br_input.c
+++ b/net/bridge/br_input.c
@@ -107,7 +107,7 @@ int br_handle_frame_finish(struct net *net, struct sock *sk, struct sk_buff *skb
 
 	brmctx = &p->br->multicast_ctx;
 	pmctx = &p->multicast_ctx;
-	if (!br_allowed_ingress(p->br, nbp_vlan_group_rcu(p), skb, &state,
+	if (!br_allowed_ingress(p->br, nbp_vlan_group_rcu(p), &skb, &state,
 				&vlan))
 		goto out;
 	vid = vlan ? vlan->vid : 0;
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 7b12ba946..f6b8e5799 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1724,7 +1724,7 @@ br_multicast_ctx_options_equal(const struct net_bridge_mcast *brmctx1,
 /* br_vlan.c */
 #ifdef CONFIG_BRIDGE_VLAN_FILTERING
 bool br_allowed_ingress(const struct net_bridge *br,
-			struct net_bridge_vlan_group *vg, struct sk_buff *skb,
+			struct net_bridge_vlan_group *vg, struct sk_buff **pskb,
 			u8 *state, struct net_bridge_vlan **vlan);
 bool br_allowed_egress(struct net_bridge_vlan_group *vg,
 		       const struct sk_buff *skb);
@@ -1849,7 +1849,7 @@ static inline u16 br_vlan_flags(const struct net_bridge_vlan *v, u16 pvid)
 #else
 static inline bool br_allowed_ingress(const struct net_bridge *br,
 				      struct net_bridge_vlan_group *vg,
-				      struct sk_buff *skb,
+				      struct sk_buff **pskb,
 				      u8 *state,
 				      struct net_bridge_vlan **vlan)
 
diff --git a/net/bridge/br_vlan.c b/net/bridge/br_vlan.c
index 43ca46a5b..f88b8c0d4 100644
--- a/net/bridge/br_vlan.c
+++ b/net/bridge/br_vlan.c
@@ -577,10 +577,11 @@ struct sk_buff *br_handle_vlan(struct net_bridge *br,
 /* Called under RCU */
 static bool __allowed_ingress(const struct net_bridge *br,
 			      struct net_bridge_vlan_group *vg,
-			      struct sk_buff *skb, u8 *state,
+			      struct sk_buff **pskb, u8 *state,
 			      struct net_bridge_vlan **vlan)
 {
 	struct pcpu_sw_netstats *stats;
+	struct sk_buff *skb = *pskb;
 	struct net_bridge_vlan *v;
 	bool tagged;
 	u16 vid;
@@ -663,6 +664,7 @@ static bool __allowed_ingress(const struct net_bridge *br,
 	}
 
 	*vlan = v;
+	*pskb = skb;
 
 	return true;
 
@@ -672,7 +674,7 @@ static bool __allowed_ingress(const struct net_bridge *br,
 }
 
 bool br_allowed_ingress(const struct net_bridge *br,
-			struct net_bridge_vlan_group *vg, struct sk_buff *skb,
+			struct net_bridge_vlan_group *vg, struct sk_buff **pskb,
 			u8 *state, struct net_bridge_vlan **vlan)
 {
 	/* If VLAN filtering is disabled on the bridge, all packets are
@@ -680,11 +682,11 @@ bool br_allowed_ingress(const struct net_bridge *br,
 	 */
 	*vlan = NULL;
 	if (!br_opt_get(br, BROPT_VLAN_ENABLED)) {
-		BR_INPUT_SKB_CB(skb)->vlan_filtered = false;
+		BR_INPUT_SKB_CB(*pskb)->vlan_filtered = false;
 		return true;
 	}
 
-	return __allowed_ingress(br, vg, skb, state, vlan);
+	return __allowed_ingress(br, vg, pskb, state, vlan);
 }
 
 /* Called under RCU. */
-- 
2.43.0

