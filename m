Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037322;
	b=QdomDK14hK2q/UbbAO1QSyV2/qMotpn/Li847yEh8yArzQYu+8UjftiebintjgeY/772
	 wZA7jOdIkZ3J2Ac9vwR3T9tATqNaeeYv01xJU1gBJdDy50TbFPTGLgSJvSccE32d5k0/M
	 +tpSoDfD5T0QQr9ZlDSN8IT5mKGyUEiNVVrfeXzxoEMJ8ccXMqB8MC+wvpzJngtuYv87k
	 3eb/zIW27abflYZJUEXKzYLhYPRflS1OIMCXh9OM0XwGQDwRdY6mNGXV+s+66HPgs4/nR
	 toCgSk2YvZmSeyCRkWYfBeZyAtsl7gHE9NlGgFruLPP2nhdyC8S5+2LI4RDgZ4Mvphw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xB53NPwvXL0c+X4TO7cWDLl1JnvqjwCdQ+8aEHC4GrE=;
	b=rB76sSWNbY9d+qIuAIOA2A4Z11Jyljlmb//pJlMkJp6n+Yh/Xun2sAgK/d8b76zmJUVX
	 8LAgTjeGCb/HNBGbCNhWnR2JKDpM5JwBKJw2EVsHCKFqaJcxxEy29F/g1s0iNzlc5z7uV
	 EeHLXdW+eqZz/MAkC9YBapuvE4dciYKSqNTnAUmIBCmCQQOK60FQCSKHmGICjGOFF7SJ8
	 aNNFRsDT91pICsK1xTinROAxdYH833dBq9OfxPMUfLweNmS4e8Ys5VIfwZDVDmR4gIdHv
	 s3qX5kNe5O4GjHgJEVjZkkFOZwWaENUgy+fBppMKBrbBBRYWZlP6x87SacU+jfx+DDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfAIp6Ob;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA52606A32F
	for <bridge@lists.linux.dev>; Sat, 12 Dec 2026 01:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA52606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfAIp6Ob
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so2649029eec.1
        for <bridge@lists.linux.dev>; Fri, 11 Dec 2026 17:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037321; x=1797642121; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xB53NPwvXL0c+X4TO7cWDLl1JnvqjwCdQ+8aEHC4GrE=;
        b=mfAIp6Ob3GhAcD/h2WtyGz+cmwNNR6eyFjI6Op6rE6xoioU+U5OX9ReMvv2HrzVJ2R
         5nSNEQcmhPsFN4ibdjhzNy3kh5jV1Q1Jlo5ctr/j2KU+vH87gIyLlnVYY1NvKJmuVaAH
         /CSY72e3ImuRZghA53uIMP/j61rOTnS6yFxV29koVc567jqf+tneutzFS3Bc/n7Si8xI
         ppMnG0KKObu3KanXfBC0SYx5ND+A6GM7txKEfHMzvbgFLGGgfG8J5v6NFwyIg1vUIG3L
         7LH0F9J43Lt6sYwQVLxIbnY4XJkdVjzzVl+E1yw3MBMFlEYctVVeVe+XEh24x3Tg4DtN
         Yg1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037321; x=1797642121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xB53NPwvXL0c+X4TO7cWDLl1JnvqjwCdQ+8aEHC4GrE=;
        b=Nh6/+N0wYC2afixoHf62e/mmX4cBMzBBdBelUIyp2agfPv+yI0WpE6smvAmRpDo29j
         nPjZA2O5gbnP6qUo2So2xFBMRfuUGAi0oA27v/AeRrJFQauD8bUhHr3k/iGGbOg9F6aJ
         hXHx/LAwEbb5bkVY2wDNIgXLuLvvzdvdO/jq+oUHsM5YkgARNkEfLSAteqSmTdBl60Oj
         V/rv+wl3utO6tZscdfh/fXKfazMZaHSEscTEd7UF7H/o3oD/83b4wnFXeJY0kIgtuIum
         oUBpLzFGlNpisdzwQJfH+s+ujBe7IKTJ3NAZPmXs5qSpgzQzuXHvXgLTGyXKqt9PZkZ4
         dFrg==
X-Forwarded-Encrypted: i=1; AL+hErH1VJe6IenraaY0lWkgqEq1cX/TMHhdN6V04m7vHpjYq8w6ngwMKTyxX1eudEgCrS9EUJFGp3w=@lists.linux.dev
X-Gm-Message-State: AB4q+uGpBRvob1FQFBc0z1iJoL6fPcBtY+A6Wu/UY8lS5JKHxiRJ2s5u
	hCUFx2ny3C7/D7EvguWqGpxUiI43kfqQGYRel64iZ0d7l5KY6AAtLDDt
X-Gm-Gg: AZFdTZch/XNJECeuCon1MOZkNq20N2odN/SZ149u29xwiFazjnmkSvxPBb7OMduME0U
	alQq4hwqTxdnb5bYS5EVxFQtv7Goo+oOK8qHNaFFEqzcimSCOQlpIIaNa3PMBYS5pOrMD9hVoTA
	Jl7cEOD4JY7Jz4Vg2pF249TpuRT3yVGpSfrw9og0jNdAngLUyeh4jIg6kAGmll+zpIbnEqKIsd7
	qdQ5qsMQTdOssisQhXvQCyBXy3jEnXxsjxENXgXztx93Nc+vV4UMuWXpXjuBnhiZ5g/t3uegSdW
	58ZTLIHrsQG8njv066RPUxI4DjVnes1BpOwr94gAF82QJP5mCldEqMq4MBL9TD6Z8a05t35Ts71
	reN7jW5TrntJnT8jIaHUwqyVriA1pwdZQJjanmLuPQpHmJLWBobtkXOJKdYrHpY6hYaNudTXy7g
	EJacRErBnSyoTnrgLkUtDR7jT1lMMpesKy/rovB0eFwHBkDRCF4NyFU8UGlMarokHL6SspJ4hsw
	fvIbwlQH4H0IrMttluqo0BSQl5WDHd8FhzfoITFL/onBCLN7yXB5NWM8NPZ4EEW3c90g/1HMC2o
	36Q6e5sBwC1ttZVJJ8SzefIcs+NxltFhUjYWP7vzxAixfmRBCQEvmCrmrHxLnPOkQ+MC1FDsgfO
	x9IyZWLVtqai8k9U1gdkOXnk=
X-Received: by 2002:a05:7300:6d08:b0:386:688:7f25 with SMTP id 5a478bee46e88-389f634421cmr419795eec.18.1797037320702;
        Fri, 11 Dec 2026 17:02:00 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm940398eec.8.2026.12.11.17.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:02:00 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v5 4/4] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Fri, 11 Dec 2026 17:01:42 -0800
Message-ID: <20261212010142.3570196-5-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212010142.3570196-1-koralilgun@gmail.com>
References: <20261212010142.3570196-1-koralilgun@gmail.com>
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

From: Koral Ilgun <koral.ilgun@adtran.com>

A switchdev driver can stop the offload of a bridge port while the port
stays in the bridge. DSA does this when the last switch port leaves a
LAG that stays a bridge port, and ocelot and dpaa2-switch do the same in
ocelot_netdevice_pre_lag_leave() and dpaa2_switch_port_prechangeupper().
nbp_switchdev_del() then keeps the hwdom of the port, and
nbp_switchdev_hwdom_put() finds the port itself in the port list, so the
hwdom also stays busy. If the other ports with that hwdom leave the
bridge before the port, nothing releases the hwdom.
dsa_port_change_conduit() leaves a port in the same state when its new
offload fails. mlxsw does the same to a VXLAN bridge port when the last
mlxsw port leaves the bridge.

After BR_HWDOM_MAX - 1 such leaks, nbp_switchdev_hwdom_set() returns
-EBUSY for a port that needs a new hwdom, so the first port of a switch
cannot join the bridge. While the stale hwdom stays,
nbp_switchdev_allowed_egress() also refuses the port for each frame that
another port of the switch forwarded in hardware, although the switch no
longer forwards to the port.

Clear the hwdom when the last offload of the port stops. Make
nbp_switchdev_hwdom_set() skip a port without a hwdom, so that a port
does not take hwdom 0 from itself or from another port that stopped the
offload. The skip also fixes a LAG that is already a bridge port when
its first switch port joins: nbp_switchdev_hwdom_set() can find the LAG
itself in the list and give it hwdom 0. The bridge then refuses each port
without a hwdom for a frame from the LAG with offload_fwd_mark, and a
later port of the same switch copies hwdom 0. With the skip, such a
port can get -EBUSY when all hwdoms are busy; the previous patch keeps
offload_count right for that case.

When the last switch port leaves a LAG, the LAG now has no hwdom from
dsa_port_pre_lag_leave() until dsa_port_lag_leave(), while the switch
still forwards between the trunk and its other ports. A frame that the
switch already forwarded can then also go out through the LAG. No frame
from the trunk reaches the bridge through a bond in that window, because
__bond_release_one() unregisters the RX handler of the port before
bond_upper_dev_unlink(). dsa_port_change_conduit() opens the same window
for a port between dsa_port_pre_bridge_leave() and
dsa_port_bridge_leave(), and again when dsa_port_bridge_join() joins the
port to the bridge through the new conduit, from
dsa_port_bridge_create() until switchdev_bridge_port_offload() gives the
port a hwdom. There a frame from the port that the tagger marks with
offload_fwd_mark, as tag_dsa does, gets no src_hwdom: the bridge refuses
it toward each port without a hwdom, and the other ports of the switch
get a software copy of it. ocelot and dpaa2-switch have the same LAG
leave window: from ocelot_netdevice_pre_lag_leave() to
ocelot_netdevice_lag_leave(), and from
dpaa2_switch_port_prechangeupper() to dpaa2_switch_port_bond_leave().
The window lasts for one RTNL operation.

A test in nbp_switchdev_allowed_egress() that takes src_hwdom 0 as "not
forwarded in hardware" would stop the refusals in the window, but not
the duplicates, and it would make duplicates on other drivers. adin1110
and icssm mark frames from ports that never call
switchdev_bridge_port_offload(), qtnfmac marks each frame that it
receives in qtnf_classify_skb(), and icssg passes the bridge device as
brport_dev to switchdev_bridge_port_offload(). Their ports have no
hwdom, and the bridge relies on src_hwdom 0 to keep frames that the
hardware already forwarded away from the other ports without a hwdom.

The forwarding path reads the hwdom under RCU only, and
nbp_switchdev_del() clears the hwdom before BR_TX_FWD_OFFLOAD. A reader
can now see the flag with hwdom 0, and would then mark the frame for TX
forwarding offload to a port that stopped the offload, or set bit 0 of
fwd_hwdoms. Replace nbp_switchdev_can_offload_tx_fwd() with
nbp_switchdev_tx_fwd_hwdom(), which reads the hwdom once and returns 0
for a port without one, so that each caller uses the value of one read.
nbp_switchdev_frame_mark() and nbp_switchdev_allowed_egress() also read
the hwdom once, with READ_ONCE().

The fault was first seen on a downstream kernel. An out-of-tree DSA
feature there stops the offload of an isolated bridge port while the
port stays in the bridge, and frames to that port were lost. Mainline
has no such feature. An AI code review agent then read the mainline
source and found that the LAG case above reaches the same state.

The hwdom leak and the self match were reproduced on mainline with DSA.
The egress refusals, the reader race, the mlxsw, ocelot and dpaa2-switch
cases, the bonding RX path, the state that dsa_port_change_conduit()
leaves after a failed new offload, the LAG leave window and both
directions of the dsa_port_change_conduit() window come from a read of
the source.

The leak was reproduced in a VM on dsa_loop, with a local change that
adds empty port_lag_join and port_lag_leave ops to dsa_loop:

  ip link add br0 type bridge
  for i in $(seq 70); do
    ip link add bond1 type bond mode balance-xor
    ip link set bond1 master br0
    ip link set lan2 master br0 || break
    ip link set lan1 down; ip link set lan1 master bond1
    ip link set lan2 nomaster; ip link set lan1 nomaster
    ip link del bond1
  done

Without the fix, the join of lan2 fails with EBUSY in round 64. With
the fix, all 70 rounds pass. In the same VM, a bond that is a bridge
port before lan1 joins it gets hwdom 0 without the fix, and lan2 then
copies hwdom 0; with the fix, both get hwdom 1. A local trace printed
the hwdom. With the fix, a ping between two veth ports of a bridge that
also holds an offloaded dsa_loop port passes 20 of 20. No kernel
selftest ran, and no switch marked a frame.

This patch was prepared with Claude Code (Anthropic). It wrote the
code change, this changelog and the reproducer, and ran the tests in
the VM, under my direction; a separate model instance reviewed the
patch. I reviewed the result and checked the test output.

Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 net/bridge/br_switchdev.c | 67 +++++++++++++++++++++++++++------------
 1 file changed, 47 insertions(+), 20 deletions(-)

diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
index 8de12d56452d..52b51b8753f4 100644
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -11,17 +11,33 @@
 
 static struct static_key_false br_switchdev_tx_fwd_offload;
 
-static bool nbp_switchdev_can_offload_tx_fwd(const struct net_bridge_port *p,
-					     const struct sk_buff *skb)
+/*
+ * Returns the hwdom of the egress port if the frame can use TX forwarding
+ * offload to it, or 0.
+ */
+static int nbp_switchdev_tx_fwd_hwdom(const struct net_bridge_port *p,
+				      const struct sk_buff *skb)
 {
+	int hwdom;
+
 	if (!static_branch_unlikely(&br_switchdev_tx_fwd_offload))
-		return false;
+		return 0;
 
 	if (br_multicast_igmp_type(skb))
-		return false;
+		return 0;
+
+	if (!test_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags))
+		return 0;
+
+	/*
+	 * nbp_switchdev_del() clears the hwdom before the flag, while the
+	 * port can stay in the bridge.
+	 */
+	hwdom = READ_ONCE(p->hwdom);
+	if (hwdom == BR_INPUT_SKB_CB(skb)->src_hwdom)
+		return 0;
 
-	return test_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags) &&
-	       (p->hwdom != BR_INPUT_SKB_CB(skb)->src_hwdom);
+	return hwdom;
 }
 
 bool br_switchdev_frame_uses_tx_fwd_offload(struct sk_buff *skb)
@@ -41,7 +57,7 @@ void br_switchdev_frame_set_offload_fwd_mark(struct sk_buff *skb)
 void nbp_switchdev_frame_mark_tx_fwd_offload(const struct net_bridge_port *p,
 					     struct sk_buff *skb)
 {
-	if (nbp_switchdev_can_offload_tx_fwd(p, skb))
+	if (nbp_switchdev_tx_fwd_hwdom(p, skb))
 		BR_INPUT_SKB_CB(skb)->tx_fwd_offload = true;
 }
 
@@ -53,24 +69,29 @@ void nbp_switchdev_frame_mark_tx_fwd_offload(const struct net_bridge_port *p,
 void nbp_switchdev_frame_mark_tx_fwd_to_hwdom(const struct net_bridge_port *p,
 					      struct sk_buff *skb)
 {
-	if (nbp_switchdev_can_offload_tx_fwd(p, skb))
-		set_bit(p->hwdom, &BR_INPUT_SKB_CB(skb)->fwd_hwdoms);
+	int hwdom = nbp_switchdev_tx_fwd_hwdom(p, skb);
+
+	if (hwdom)
+		set_bit(hwdom, &BR_INPUT_SKB_CB(skb)->fwd_hwdoms);
 }
 
 void nbp_switchdev_frame_mark(const struct net_bridge_port *p,
 			      struct sk_buff *skb)
 {
-	if (p->hwdom)
-		BR_INPUT_SKB_CB(skb)->src_hwdom = p->hwdom;
+	int hwdom = READ_ONCE(p->hwdom);
+
+	if (hwdom)
+		BR_INPUT_SKB_CB(skb)->src_hwdom = hwdom;
 }
 
 bool nbp_switchdev_allowed_egress(const struct net_bridge_port *p,
 				  const struct sk_buff *skb)
 {
 	struct br_input_skb_cb *cb = BR_INPUT_SKB_CB(skb);
+	int hwdom = READ_ONCE(p->hwdom);
 
-	return !test_bit(p->hwdom, &cb->fwd_hwdoms) &&
-		(!skb->offload_fwd_mark || cb->src_hwdom != p->hwdom);
+	return !test_bit(hwdom, &cb->fwd_hwdoms) &&
+		(!skb->offload_fwd_mark || cb->src_hwdom != hwdom);
 }
 
 /* Flags that can be offloaded to hardware */
@@ -221,10 +242,14 @@ static int nbp_switchdev_hwdom_set(struct net_bridge_port *joining)
 	struct net_bridge_port *p;
 	int hwdom;
 
-	/* joining is yet to be added to the port list. */
+	/*
+	 * joining can already be in the port list, and so can another port
+	 * that stopped the offload but stays a member. Both have no hwdom.
+	 */
 	list_for_each_entry(p, &br->port_list, list) {
-		if (netdev_phys_item_id_same(&joining->ppid, &p->ppid)) {
-			joining->hwdom = p->hwdom;
+		if (p->hwdom &&
+		    netdev_phys_item_id_same(&joining->ppid, &p->ppid)) {
+			WRITE_ONCE(joining->hwdom, p->hwdom);
 			return 0;
 		}
 	}
@@ -234,7 +259,7 @@ static int nbp_switchdev_hwdom_set(struct net_bridge_port *joining)
 		return -EBUSY;
 
 	set_bit(hwdom, &br->busy_hwdoms);
-	joining->hwdom = hwdom;
+	WRITE_ONCE(joining->hwdom, hwdom);
 	return 0;
 }
 
@@ -243,9 +268,9 @@ static void nbp_switchdev_hwdom_put(struct net_bridge_port *leaving)
 	struct net_bridge *br = leaving->br;
 	struct net_bridge_port *p;
 
-	/* leaving is no longer in the port list. */
+	/* leaving is still in the port list if it stays a member. */
 	list_for_each_entry(p, &br->port_list, list) {
-		if (p->hwdom == leaving->hwdom)
+		if (p != leaving && p->hwdom == leaving->hwdom)
 			return;
 	}
 
@@ -305,8 +330,10 @@ static void nbp_switchdev_del(struct net_bridge_port *p)
 	if (p->offload_count)
 		return;
 
-	if (p->hwdom)
+	if (p->hwdom) {
 		nbp_switchdev_hwdom_put(p);
+		WRITE_ONCE(p->hwdom, 0);
+	}
 
 	if (test_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags)) {
 		clear_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags);
-- 
2.43.0

