Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848475;
	b=qSkhrYLGNvXx23nL1a/zM6v4G7b9jLwmN6nnGJB9n94H+yYshi/a/NkrZz3DOvqKWpZ6
	 hIGbB37VcJRyEBvk8T5JvccbmeCp1K6no3sXaaxoyAIVoibek7671vWXcDehgDRS3p22K
	 D4l52fNW1asJKqUSvCz3NoLa+7xae7rQ5EKjmvIVrZ8fBrByVQCm6BDRwvBfV6HyaFmNm
	 A5UTNTSPCnCoCEBmB89IBxwCCJ5x5jumBw7XL1ENhkBson+TDCNU5jBJM151wKBf6vE8k
	 5SL+MMQbKXaVQURPjgoVtRmTWn286nWnp5TKU4AN0s0vojSCGiYZ9aAnSdlTtn58xpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848475;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=hQFY3xYQ0GzP5joGPEitkLvgCoLWAUvu5jTIiG+4vKs=;
	b=Krirbf6jK0rCUhZDcK+1h78hIwnhgqbegVpJzzyosY9CD19G0MGJ58RKnSbp8/x80EZl
	 cZ+gjYl9UfumKDAwEYhuhT6bq5nxbq9OGHTXPiha7iAazvkQeqbFQN71LL/zXzq1NghuO
	 A6Z/4BGBokpI8YQfg/RvzKgOduMeRjQZnscvoK9BWFe+lyjGFP8QwUpa3XusYQbrWIMAf
	 H//7xkR18evPNIpaR/zSj1g594uRN556gLNTGYdOIWF5vijnv7B4c6KfG/GPahhRNph97
	 wHVUoaPc9rKgAbvyIJdGg1N+yNyil+3zlEWc8gajyDh2+BETHVYmHW9UxhBkL9Phagg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AcZ9cH2n;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F51160A2603
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 20:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F51160A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AcZ9cH2n
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f03f3631b2so9565375ad.2
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 12:34:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848474; x=1797453274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQFY3xYQ0GzP5joGPEitkLvgCoLWAUvu5jTIiG+4vKs=;
        b=FQ+SLSepcG46/a1lAx+SpkSuMeW+WcJmKgywb36CuEaKZFSz6V9s71wMHhR30mMAub
         nactXGSZiAKI5k3h4hkRYw+mCBjciWLUYMYmiySzJQoKel6rdCv1DqexLOWazz8DMB/V
         mnHISH0nCNBxuKt1Vs1GtEfeaKXZsXqjiVi4IgKJtKqEvYxxEM+7+PgQMudWyWL4IsI1
         ilsHZ5J+Dks/BaQ19L8WkwqnAqMgt7AzhIWtWr/YZe7O1aI/dKDUAixscMLSaJaUu3EP
         MMMylUKdY9C9hstm5UBFGU5DajBcR5FFUqrcONQKrED/mXvfmMQVAldpAPNEGnd7dNV2
         8wbQ==
X-Forwarded-Encrypted: i=1; AL+hErHQFiFmj6IaYdhzZozsulc4q5XBrIyYmVErBHdrdv0f4yY30E2HAgT42CwLFGY8g6LDZb8N3yo=@lists.linux.dev
X-Gm-Message-State: AB4q+uEfWx3rJ+Jt7fMVGBXlC+0iQ4jPzp+vz0sd42qyG5G/AG9TM0ge
	gK8enf553EQ4i6UPE5hJ15Ug2nNlNOU9lwrUr/AVcDEaxThTZ62sBPFxY7nt4GHLejJ5Ee3I9Yf
	zldJe8su22skRKfQmsVvZda5EBejvBPe44f9AKMHzHOH0dXF0zM63cNpWXmSvUZhYcjmrJlGqNU
	5sWazL3S2d8J3Gigmc2TmpAPgSLvnJVjRdZ/p58nc/1HgurvGZhM8Em/R7wqFeZL4Zn70l1LcWM
	X4q3Vxs/gNWx04q
X-Gm-Gg: AZFdTZcD1ma29Bwck6615QepyrfbbD6x/donV4TeJiG54Wa20TN010iuzEchUkc7gwi
	VySawd6Z5hG7Qwq3DEFeO9cE+ARCwr201vD3IGKmfojxmSXsyFJX3aV15fidYLr479vsus+0y85
	sP5E6djnLBAP0AUagB6SEBaJ/XYx7V2I9UlkF1ESCDMBf8EUWWKpEiWPBKep8VkLf7tJg/gXu3I
	Ev3/LYZ/ilaDJya3F3n60NnB5/qP9EG6kYPTNPtSBm3359mwmhMljCvsP0CUDOuWYhMpDa90N+P
	bkv4h2Wh3i2z/0PhWan7L0AT8vVxxRAlJ2adxLlkZpzuDrnHBdDPYv/FI12cRSAOIW1xuyEYOWf
	mLcqxNIW5i8pKRwgPJxELCmqFM5BNG7KXoesAx3r9HidfO7c9BbgO3avevqlmiDdcK5Q95XeU3G
	LhYWTNaGztd7/Ig8HcILsgcU29q+iEqyb6OgOPtefx
X-Received: by 2002:a17:903:32c5:b0:2ef:e0a1:1015 with SMTP id d9443c01a7336-2f42c5362a4mr35333665ad.27.1796848474221;
        Wed, 09 Dec 2026 12:34:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c3fbd6csm1217865ad.45.2026.12.09.12.34.33
        for <bridge@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:34:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3e7ba879so28875471cf.2
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 12:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848473; x=1797453273; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQFY3xYQ0GzP5joGPEitkLvgCoLWAUvu5jTIiG+4vKs=;
        b=AcZ9cH2nkWUDdVY2OY03zBbIRTH/BVIHMjCW2ZZ/3S1GjHN9XpuGBpucGFY+cjfZt8
         dojnDN8DUry3gkNSQI8S61GTQnFEDeS5NGoacMzqfSAMY0IE2Q/VyJ/NmHRY5Z/odIbR
         IJuO1WnmCDbuB/g+ShHM8bYwpIiQ609hwzCfM=
X-Forwarded-Encrypted: i=1; AL+hErFeBt74tjgEgmSBpD/AgmmgxMk5m1iMMi6k0solpGOku8SGvJoiMr+jytLECb0vxUiY2Mam0Yc=@lists.linux.dev
X-Received: by 2002:a05:622a:228a:b0:536:699d:9a1c with SMTP id d75a77b69052e-55e7d91100amr62204811cf.2.1796848472821;
        Wed, 09 Dec 2026 12:34:32 -0800 (PST)
X-Received: by 2002:a05:622a:228a:b0:536:699d:9a1c with SMTP id d75a77b69052e-55e7d91100amr62204191cf.2.1796848472314;
        Wed, 09 Dec 2026 12:34:32 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:31 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	razor@blackwall.org,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	devicetree@vger.kernel.org,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	olteanv@gmail.com,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 3/8] net: flow_offload: allow drivers to validate and invalidate cached paths
Date: Wed,  9 Dec 2026 12:34:06 -0800
Message-ID: <20261209203411.1103378-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A classifier can lack the mark, DSCP and output-interface context used
to select its forwarding path. Provide optional owner validation and
invalidation callbacks so an accelerator can validate the actual cached
routes and Ethernet peers without mistaking a partial FIB lookup for
proof that a software path is stale.

Retain direct-path dst references for hardware consumers and mark those
held only for driver validation. Keep the existing automatic route-check
policy for direct, neighbour, tunnel and XFRM paths. Validate without
creating a neighbour; missing or unsupported context is unavailable
validation rather than a stale software owner. Optionally return the
authoritative peer MAC from the reverse direct Ethernet path.

Invalidation marks the owning connection for teardown. Owners retain
cookies through an RCU grace period after DESTROY and drivers stop new
callbacks when rules are destroyed. Keep conntrack ownership until the
asynchronous deletion completes.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v3:
  - Split v2 patch 3 into the generic cached-owner API, per-flow bridge
    cache validation, and bridge STP accessor preparation. Keep this patch
    independent of bridge, netevent and network-namespace changes.

 include/net/flow_offload.h            | 14 ++++
 include/net/netfilter/nf_flow_table.h |  8 ++-
 net/netfilter/nf_flow_table_core.c    | 12 ++--
 net/netfilter/nf_flow_table_offload.c | 97 +++++++++++++++++++++++++++
 net/netfilter/nft_flow_offload.c      |  6 +-
 5 files changed, 128 insertions(+), 9 deletions(-)

diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
index 70a02ee143080..ab5c0677debb4 100644
--- a/include/net/flow_offload.h
+++ b/include/net/flow_offload.h
@@ -697,6 +697,20 @@ struct flow_cls_offload {
 	bool use_act_stats;
 	unsigned long cookie;
 	struct flow_rule *rule;
+	/* Optional owner notification when a rule no longer represents the path.
+	 * Call under RCU; the owner retains the cookie and callback until a
+	 * grace period after DESTROY. Drivers must stop new calls at DESTROY.
+	 * The callback must not sleep or call back into the offload driver.
+	 */
+	void (*invalidate)(unsigned long cookie);
+	/* Optional cached-path validation, called under RCU during REPLACE.
+	 * Return 0 for a valid path, -ESTALE for a demonstrably stale path,
+	 * or -EOPNOTSUPP when validation is unavailable. Do not sleep or
+	 * call back into the driver. The callback does not invalidate its owner.
+	 * If ingress_mac is non-NULL, also return the peer MAC from the cached
+	 * reverse Ethernet path, or -EOPNOTSUPP if it is unavailable.
+	 */
+	int (*validate)(unsigned long cookie, u8 *ingress_mac);
 	struct flow_stats stats;
 	u32 classid;
 };
diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 5b22d31cb1407..99cb087ff0b2b 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -154,7 +154,8 @@ struct flow_offload_tuple {
 					encap_num:2,
 					needs_gso_segment:1,
 					tun_num:2,
-					in_vlan_ingress:2;
+					in_vlan_ingress:2,
+					dst_validation_only:1;
 	u16				mtu;
 	u32				dst_cookie;
 	struct dst_entry		*dst_cache;
@@ -305,7 +306,7 @@ nf_flow_table_offload_del_cb(struct nf_flowtable *flow_table,
 }
 
 void flow_offload_route_init(struct flow_offload *flow,
-			     struct nf_flow_route *route);
+			     struct nf_flow_route *route, bool keep_dst);
 
 int flow_offload_add(struct nf_flowtable *flow_table, struct flow_offload *flow);
 void flow_offload_refresh(struct nf_flowtable *flow_table,
@@ -313,7 +314,8 @@ void flow_offload_refresh(struct nf_flowtable *flow_table,
 
 static inline bool nf_flow_dst_check(struct flow_offload_tuple *tuple)
 {
-	if (!tuple->dst_cache)
+	/* A driver-only reference must not change direct-path/GC semantics. */
+	if (!tuple->dst_cache || tuple->dst_validation_only)
 		return true;
 
 	return dst_check(tuple->dst_cache, tuple->dst_cookie);
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 0efa55de878ee..43dacdcdd5979 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -96,7 +96,7 @@ static struct dst_entry *nft_route_dst_fetch(struct nf_flow_route *route,
 
 static int flow_offload_fill_route(struct flow_offload *flow,
 				   struct nf_flow_route *route,
-				   enum flow_offload_tuple_dir dir)
+				   enum flow_offload_tuple_dir dir, bool keep_dst)
 {
 	struct flow_offload_tuple *flow_tuple = &flow->tuplehash[dir].tuple;
 	struct dst_entry *dst = nft_route_dst_fetch(route, dir);
@@ -127,7 +127,9 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 
 	switch (route->tuple[dir].xmit_type) {
 	case FLOW_OFFLOAD_XMIT_DIRECT:
-		if (route->tuple[!dir].in.num_tuns) {
+		flow_tuple->dst_validation_only = keep_dst &&
+			!route->tuple[!dir].in.num_tuns;
+		if (keep_dst || route->tuple[!dir].in.num_tuns) {
 			flow_tuple->dst_cache = dst;
 			flow_tuple->dst_cookie =
 				flow_offload_dst_cookie(flow_tuple);
@@ -162,10 +164,10 @@ static void nft_flow_dst_release(struct flow_offload *flow,
 }
 
 void flow_offload_route_init(struct flow_offload *flow,
-			     struct nf_flow_route *route)
+			     struct nf_flow_route *route, bool keep_dst)
 {
-	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_ORIGINAL);
-	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_REPLY);
+	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_ORIGINAL, keep_dst);
+	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_REPLY, keep_dst);
 	flow->type = NF_FLOW_OFFLOAD_ROUTE;
 }
 EXPORT_SYMBOL_GPL(flow_offload_route_init);
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4365859220e6a..7e36a037eb891 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -7,7 +7,10 @@
 #include <linux/netdevice.h>
 #include <linux/tc_act/tc_csum.h>
 #include <net/flow_offload.h>
+#include <kunit/static_stub.h>
+#include <net/arp.h>
 #include <net/ip_tunnels.h>
+#include <net/route.h>
 #include <net/netfilter/nf_flow_table.h>
 #include <net/netfilter/nf_tables.h>
 #include <net/netfilter/nf_conntrack.h>
@@ -885,6 +888,98 @@ static int nf_flow_offload_alloc(const struct flow_offload_work *offload,
 	return 0;
 }
 
+static struct flow_offload *nf_flow_offload_cookie_flow(unsigned long cookie)
+{
+	struct flow_offload_tuple *tuple = (struct flow_offload_tuple *)cookie;
+	struct flow_offload_tuple_rhash *tuplehash;
+	struct flow_offload *flow;
+
+	tuplehash = container_of(tuple, struct flow_offload_tuple_rhash, tuple);
+	flow = container_of(tuplehash, struct flow_offload, tuplehash[tuple->dir]);
+	return flow;
+}
+
+static void nf_flow_offload_invalidate(unsigned long cookie)
+{
+	flow_offload_teardown(nf_flow_offload_cookie_flow(cookie));
+}
+
+/* Look up the next hop of a cached IPv4 route without creating an entry:
+ * a neighbour which was garbage collected does not make the path stale.
+ * Must be called under RCU.
+ */
+static struct neighbour *nf_flow_offload_neigh(const struct dst_entry *dst,
+					       struct net_device *dev,
+					       const struct flow_offload_tuple *other)
+{
+	KUNIT_STATIC_STUB_REDIRECT(nf_flow_offload_neigh, dst, dev, other);
+	return __ipv4_neigh_lookup_noref(dev,
+					 (__force u32)rt_nexthop(dst_rtable(dst),
+								 other->src_v4.s_addr));
+}
+
+static int __nf_flow_offload_validate(unsigned long cookie)
+{
+	struct flow_offload *flow = nf_flow_offload_cookie_flow(cookie);
+	unsigned int dir;
+
+	for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+		struct flow_offload_tuple *tuple = &flow->tuplehash[dir].tuple;
+		struct flow_offload_tuple *other = &flow->tuplehash[!dir].tuple;
+		struct dst_entry *dst = tuple->dst_cache;
+		struct net_device *dev;
+		struct neighbour *neigh;
+		u8 mac[ETH_ALEN];
+
+		if (!dst)
+			return -EOPNOTSUPP;
+		/* This is the actual route selected with the packet's policy
+		 * context, including mark, DSCP and the reverse lookup's oif.
+		 */
+		if (!dst_check(dst, tuple->dst_cookie))
+			return -ESTALE;
+		if (tuple->xmit_type != FLOW_OFFLOAD_XMIT_DIRECT)
+			continue;
+		/* A stacked path may have a different final Ethernet neighbour.
+		 * Do not mistake that unsupported context for a stale owner.
+		 */
+		dev = dst_dev_rcu(dst);
+		if (tuple->l3proto != NFPROTO_IPV4)
+			return -EOPNOTSUPP;
+		/* Without an entry the path is not proven stale. */
+		neigh = nf_flow_offload_neigh(dst, dev, other);
+		if (!neigh)
+			return -EOPNOTSUPP;
+		neigh_ha_snapshot(mac, neigh, dev);
+		if (!(READ_ONCE(neigh->nud_state) & NUD_VALID) ||
+		    !ether_addr_equal(mac, tuple->out.h_dest))
+			return -ESTALE;
+		if (dev->ifindex != tuple->out.ifidx)
+			return -EOPNOTSUPP;
+	}
+	return 0;
+}
+
+static int nf_flow_offload_validate(unsigned long cookie, u8 *ingress_mac)
+{
+	int err;
+
+	rcu_read_lock();
+	err = __nf_flow_offload_validate(cookie);
+	if (!err && ingress_mac) {
+		const struct flow_offload_tuple *tuple = (void *)cookie;
+		struct flow_offload *flow = nf_flow_offload_cookie_flow(cookie);
+		const struct flow_offload_tuple *other = &flow->tuplehash[!tuple->dir].tuple;
+
+		if (other->xmit_type != FLOW_OFFLOAD_XMIT_DIRECT)
+			err = -EOPNOTSUPP;
+		else
+			ether_addr_copy(ingress_mac, other->out.h_dest);
+	}
+	rcu_read_unlock();
+	return err;
+}
+
 static void nf_flow_offload_init(struct flow_cls_offload *cls_flow,
 				 __be16 proto, int priority,
 				 enum flow_cls_command cmd,
@@ -896,6 +991,8 @@ static void nf_flow_offload_init(struct flow_cls_offload *cls_flow,
 	cls_flow->common.extack = extack;
 	cls_flow->command = cmd;
 	cls_flow->cookie = (unsigned long)tuple;
+	cls_flow->invalidate = nf_flow_offload_invalidate;
+	cls_flow->validate = nf_flow_offload_validate;
 }
 
 static int nf_flow_offload_tuple(struct nf_flowtable *flowtable,
diff --git a/net/netfilter/nft_flow_offload.c b/net/netfilter/nft_flow_offload.c
index d3c5651dd6997..05207ca808ee7 100644
--- a/net/netfilter/nft_flow_offload.c
+++ b/net/netfilter/nft_flow_offload.c
@@ -113,7 +113,11 @@ static void nft_flow_offload_eval(const struct nft_expr *expr,
 	if (!flow)
 		goto err_flow_alloc;
 
-	flow_offload_route_init(flow, &route);
+	/* Hardware admission may validate the route used to build a direct path.
+	 * Keep its reference and cookie instead of reconstructing a lookup with
+	 * incomplete policy-routing inputs in the driver.
+	 */
+	flow_offload_route_init(flow, &route, nf_flowtable_hw_offload(flowtable));
 	if (tcph)
 		flow_offload_ct_tcp(ct);
 
