Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549085;
	b=Fj72ngm7dzN5+P6H4Znoh465lAc+3XUf3OQNgpjjxGKNwo6kEfRHqN5Zx7TKESJKBL0P
	 FtkSTdXTNhB+i9a2sfnwiDfcpy/eE2nhnYlcgLSkbP+SOkdKwdgHgNet9DAjtnpfCrvWb
	 PVl3Yu3Z1k0uWlBTXFDcGyih6f1t0qEUYM4Dx9leRWuMvRzPOG+LikWrGJfF/Bt0PaJ7Z
	 Q0izPboA1/7MREifgFg+FDfVN0YVV68DAxhaW8jIxSOer74Hga5UOXDo6AAoBtFRO5pWW
	 EEh6JDaI3CesFCCce3VkFZrPH3r2DPCOVw2tMLSsOJnG09uQKtmIgs7OD8vfb40v9dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pwhDO14OfxNXlIU/KoS+azEEypzvJR0d1CSuTQVzt8g=;
	b=kddARMoQQvaX56xS3/jRC0mmYhWuPREGZzmG1MAKHzwLFOHdwFHSCHAnrAps3pkB529C
	 P4++PcLcXcljhsbPRIq9duqudwz/jeq3UhX4QH+jAw6g4vQyV5S7cRNg2Bh3hl/77OEkS
	 sv4jyo1vkDnihiJ7g9VV8pFqWrQ5xAFAMKTGtBuM7DjhzLjlVoXodqqXRb55PKh3yu1dW
	 FpfnsdsZJMBFSYJRLlsdpD0VVXBAiaop9wxN2PdQjrRen2s2iCtTPuijF1UtBpOFEB9in
	 EM1v2PPk0KFCOubw/RM0/CuJ9haR7cYS4KJPEFMI6jxihxvkt0frnke/Lc9C7N19Npg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xtBIT9x7;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B520B606A68C
	for <bridge@lists.linux.dev>; Sun,  6 Dec 2026 09:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B520B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xtBIT9x7
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c51373ae637so148856366b.3
        for <bridge@lists.linux.dev>; Sun, 06 Dec 2026 01:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549083; x=1797153883; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwhDO14OfxNXlIU/KoS+azEEypzvJR0d1CSuTQVzt8g=;
        b=xtBIT9x7EJ92gs5iWUYR3otddUrj1fe9lDDfDIT30+FOweHz5IsMR5iZkc9VXl2+rW
         bSMBdZ2x7SfUfx4yOvyE3NCqCPfF7gg/lS4pAHH7Jo8oygqYj9nrRNVlTeUNzAKgCvfC
         SfbP+U15ADetXPyjRir/+cZ7RuxT1XcHN2bXFLtlOjvwAyx2nuyRl3ZC7GSrT6otvcGV
         1CBpd3MovpCjCMRrdVG26zvfSTueP3RS+8CBfxKdi9W5YGDAG6q/dF8LDf1RAIX5mzfl
         5qGvfjVBydwfroSo44lpvqLqx4oyQc9pH9aLNs0Ihmp7TGUDhLdp90uLKHxnFvJhk5LR
         JhZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549083; x=1797153883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pwhDO14OfxNXlIU/KoS+azEEypzvJR0d1CSuTQVzt8g=;
        b=eCfKKu+5PPj//ScP3pyQZqhwbZaX1jPRpdtoIkmCeVwXtye2B8c9bl0WMGEfEoEkzt
         gEXErvKcP5MXm/xEWtnZaG3YI0IupcoqKq2VzL4qc7YLU4HkMVr0TKjfUNcOOxGwX+z7
         ePOiXBcN8ZzwEvkU98W4xkEMvKzGl15OWpledazkOkTPwKa9SGlNYB5AX6PM75pAoNP3
         nmUzmWytGh7sIBqkBBwSoeVElk8B/UGXz1horieEAaNrmR4V9f1lWBfT/KUVrWFWiW1B
         vwt0VDs6fjNpyVYk+jhA3kiZW4V0nKuKbvv3vU1XfNFHa11wjaJluBDAhJOAv8UCJOa7
         pfbA==
X-Forwarded-Encrypted: i=1; AL+hErFKwiTI1PWmRYUKvJGXIOq1XGQuaaKMha6qWf84zS6qch+o3uEJASanasCsnzSLIrt6dJ+KcY0=@lists.linux.dev
X-Gm-Message-State: APuU4Z8fvuWjlOAjjZBlhWNiT1ddZfkIzckVwI5lcj4VEd4xSVPVzhPr
	bZWaABj0kJLL/wKV8yHn0ZZ7rlcPf51BSCL6XC8TXiPfyk9T+tF05ofyb+jOqJViEg==
X-Gm-Gg: AZFdTZf5EH9C+IAyifz4M/W6T5dycbQiyd4NDHf0zcOY6dg0bQRCvvf9X8TuPPrA1P4
	bbEwgOCEQtUir1hrzaTwfmmlOnll0TDDODmnU7GneFU95GO/mOTHI9RiPlVrDBQak75lWc5DswP
	oOxtKFY8m3Oakar/I94CiVhWKXrO/4dWVoUNCmlpzd4Ai28yR2Mj1vjs+nzDiHeXKIaiEREyjUL
	a8W96FqGhE0ub3lXBUdXti89EOqpIyFzGsvSZKQZ15Tcv+dOqGyLhDLTsMyuWmu7RaqClRY8LOQ
	3Uqo8xXp1hMFfgkGKOtb/mjmijhhxiRzxcZWWcrRHeiA9ugr+Ahuk7bRVPkU163k1OhRyTy0CuY
	4K6cpTvjOYth0rb880cZTA79rW4ng59OtPoEqVnzduHwdioC0V1Q3Xitu7flnipX5xfubhrIWLM
	3GiVqtrFmRASWn+oXGuKW9lIbhzGtfeA5hV4dBKp8g/MynPLcJ6HvRghslfXL2/bsWaQ5+w0vNY
	wZ1g48AEM2u6A5zlEZyaSQl2pm+kQu8MIPKkkWXgjCzmaPJTz9RfUUBIpqfP+taxKjaM8KpLliS
	tpXVMOj0StUABfTz9dlM8QKtde8bJkpj94YZYED9jZSLsSnKI8vmEOtrGuXjy7UgsEd/F7IhLg9
	m3L0QCmnJWHQ5IyoFFsgyjdNdDVcg/MMhawuHiDVoc1gymvc6zcxHpIxZ7eu3jX3KcYWtkjhzE1
	PxG6rkvZ6QpnjIx2K9lKCGBYZmRVl1dYMJFmr9QC67h+W6Nwe49JYYwJPKUaJlqH0KwNkCEeRzM
	d4lPq4mB5m3sTpIQ589cGa3QsynCmIbiocvanPilJDplZxWlnLPAsKgUVz6veQKCrxMU1gyCmIl
	5DJNkbBQ0AGus3lZciECAmKZvO2ZLFA1+i8g1NSsooU=
X-Received: by 2002:a17:907:c0b:b0:c40:4848:f7fa with SMTP id a640c23a62f3a-c5262538cecmr451638866b.44.1796549083080;
        Sun, 06 Dec 2026 01:24:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5546d69674sm75055666b.26.2026.12.06.01.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:24:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net v4 3/3] net: dsa: forward a marked frame only while its port is in a bridge
Date: Sun,  6 Dec 2026 10:24:38 +0100
Message-ID: <20261206092438.95580-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206092438.95580-1-julius@bairaktaris.de>
References: <20261206092438.95580-1-julius@bairaktaris.de>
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

The tag_dsa, tag_sja1105 and tag_vsc73xx_8021q taggers build a tag that
has the switch forward a frame in the domain of the port's bridge when
skb->offload_fwd_mark is set, which the bridge does for a port with TX
forwarding offload. They read the bridge number and device with
dsa_port_bridge_num_get() and dsa_port_bridge_dev_get() and assume that
the port is in a bridge that has a number.

It need not be. A frame the bridge marked can still be in a qdisc of the
port when the port leaves the bridge, and a frame received on a bridged
port still carries the mark its tagger set on reception when tc
redirects it to another port. With no bridge, sja1105_imprecise_xmit()
and vsc73xx_xmit() pass NULL to br_vlan_enabled(), which with
CONFIG_BRIDGE_VLAN_FILTERING reads the bridge's private area:

  BUG: KASAN: null-ptr-deref in br_vlan_enabled+0x21/0x60
  Read of size 8 at addr 0000000000000e48 by task vinject/142
  Call Trace:
   br_vlan_enabled+0x21/0x60
   vsc73xx_xmit+0x130/0x1c0
   dsa_user_xmit+0x265/0x4c0
   dev_hard_start_xmit+0xde/0x5b0
   __dev_queue_xmit+0x15f3/0x34f0
   tcf_mirred_to_dev+0x9cc/0x15a0

and dsa_xmit_ll() sends a FORWARD tag for bridge number 0, which names
the last physical switch instead of a virtual bridge device. It does the
same for a redirected frame on a port that is in a bridge without a
number: mv88e6xxx asks for bridge numbers only on switches with a
cross-chip port VLAN table, so on the others every bridge has number 0.
Each helper also reads dp->bridge on its own, so a port that leaves
between the two reads gives a bridge number without a bridge device.

Read dp->bridge once in each of the three taggers, and forward on
behalf of the bridge only when the frame is marked and the port is in a
bridge that has a number (dsa_xmit_fwd_offload()). Otherwise the frame
takes the tagger's path for an unmarked frame, which sends it to the
port the stack chose. The bridge stays valid while the tagger uses it:
dsa_port_bridge_destroy() waits with synchronize_net() before it frees
it.

Only mv88e6xxx with a port VLAN table and the tag_8021q drivers grant TX
forwarding offload. The tag_8021q drivers, sja1105 and vsc73xx, set a
maximum number of bridges, so every bridge they offload has a number,
and frames the bridge marked for them are forwarded as before.
mv88e6xxx grants it without looking at the bridge number, which is 0
for a bridge first joined on a chip without the table in a tree that
mixes chips with and without one, and for every bridge when the last
switch of the tree has index 31. The bridge then sends one marked copy
for all of the tree's ports in that bridge. It went out as FORWARD
naming the last physical switch, and with this change goes to the one
port the bridge chose. A grant of TX forwarding offload for a bridge
without a number is a driver matter outside what this change covers.

Two cases remain. A marked frame that is still queued when its port
joins another bridge is forwarded in the domain of that bridge, and a
frame received on a bridged port and redirected by tc to a port in a
bridge that has a number is forwarded in that bridge's domain instead
of only to that port. The tagger cannot tell either mark from one the
bridge set; that needs the queued frames dropped when the port's TX
forwarding offload ends, and the mark cleared where a received frame is
sent without the bridge, which this change does not do.

Fixes: d82f8ab0d874 ("net: dsa: tag_dsa: offload the bridge forwarding process")
Fixes: b6ad86e6ad6c ("net: dsa: sja1105: add bridge TX data plane offload based on tag_8021q")
Fixes: 6c87e1a47928 ("net: dsa: vsc73xx: introduce tag 8021q for vsc73xx")
Link: https://lore.kernel.org/all/20261121185821.1471559-1-julius@bairaktaris.de/ [1]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found by the hosted Sashiko reviews of v1 of "net: dsa: do not run
queued FDB events after the port left the bridge" [1] and of v2 of
this series, and the tc redirect by an LLM review (Claude) of this
change.

In QEMU with KASAN, with dsa_loop given the vsc73xx-8021q or the dsa
tagger and TX forwarding offload (test-only changes): 40 broadcasts from
the bridge held in a tbf qdisc on two user ports that then leave the
bridge oops as above with vsc73xx-8021q in 3 of 3 boots, and with dsa
go out as FORWARD tags for bridge 0 (28, 26 and 28 frames) in 3 of 3
boots; frames received on a bridged port and redirected by tc to a port
in no bridge oops as above in 3 of 3 boots. With this change, neither
oopses in 6 of 6 boots each, the frames go out with the VLAN of their
port in no bridge (vsc73xx-8021q, counted in one boot of each), and
with dsa the frames sent after the leave carry FROM_CPU tags (29, 28,
29 and 32 frames) in 4 of 4 boots. With dsa and no TX forwarding
offload, so that bridges have number 0, 10 frames received on a port of
one bridge and redirected by tc to a port of another go out as FORWARD
for bridge 0 without this change (1 boot each on net and with v2), and
as FROM_CPU to the target port with it (1 boot).

v4:
- The message and the comment of dsa_xmit_fwd_offload() no longer say
  that the bridge marks frames only for a port whose bridge has a
  number. mv88e6xxx grants TX forwarding offload for a bridge with
  number 0 in the trees named in the message, and the one marked copy
  the bridge sends for the tree's ports in that bridge now reaches only
  one port (hosted Sashiko review of v3, Medium). Code unchanged.
v3:
- Forward on behalf of the bridge only when it has a number, so that
  dsa_xmit_ll() sends no FORWARD tag for bridge 0 from a port of a
  mv88e6xxx switch without a cross-chip port VLAN table (hosted Sashiko
  review of v2, High). One helper, dsa_xmit_fwd_offload(), holds the
  check for the three taggers.
- The message and the helper's comment name a redirect into a port of a
  bridge that has a number as a case this does not fix (hosted Sashiko
  review of v2, Medium).
v3: https://lore.kernel.org/all/20261204222045.214014-4-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128133503.3887987-4-julius@bairaktaris.de/ (new in v2)

 net/dsa/tag.h               | 16 ++++++++++++++++
 net/dsa/tag_dsa.c           | 11 ++++++-----
 net/dsa/tag_sja1105.c       | 19 ++++++++++---------
 net/dsa/tag_vsc73xx_8021q.c | 10 ++++------
 4 files changed, 36 insertions(+), 20 deletions(-)

diff --git a/net/dsa/tag.h b/net/dsa/tag.h
index 0e1be1da4537e..b092c5605bdf8 100644
--- a/net/dsa/tag.h
+++ b/net/dsa/tag.h
@@ -241,6 +241,22 @@ static inline void dsa_default_offload_fwd_mark(struct sk_buff *skb)
 	skb->offload_fwd_mark = !!READ_ONCE(dp->bridge);
 }
 
+/* Whether the switch is to forward @skb on behalf of @bridge, the bridge of
+ * the user port as the tagger read it, once: only when the frame is marked
+ * and the port is in a bridge that has a number. Besides the bridge's mark for
+ * TX forwarding offload, the frame can carry one set before its port left the
+ * bridge, or one set on reception and kept by a redirect. A frame that is not
+ * forwarded on behalf of the bridge goes to the port the stack chose. This
+ * does not cover a driver that grants TX forwarding offload for a bridge
+ * without a number: the bridge sends one marked copy for all of the tree's
+ * ports in that bridge, and it reaches only this port.
+ */
+static inline bool dsa_xmit_fwd_offload(const struct sk_buff *skb,
+					const struct dsa_bridge *bridge)
+{
+	return skb->offload_fwd_mark && bridge && bridge->num;
+}
+
 /* Helper for removing DSA header tags from packets in the RX path.
  * Must not be called before skb_pull(len).
  *                                                                 skb->data
diff --git a/net/dsa/tag_dsa.c b/net/dsa/tag_dsa.c
index d5ffee35fbb53..53f17849b4cf0 100644
--- a/net/dsa/tag_dsa.c
+++ b/net/dsa/tag_dsa.c
@@ -130,13 +130,16 @@ static struct sk_buff *dsa_xmit_ll(struct sk_buff *skb, struct net_device *dev,
 				   u8 extra)
 {
 	struct dsa_port *dp = dsa_user_to_port(dev);
+	const struct dsa_bridge *bridge;
 	struct net_device *br_dev;
 	u8 tag_dev, tag_port;
 	enum dsa_cmd cmd;
 	u8 *dsa_header;
 
-	if (skb->offload_fwd_mark) {
-		unsigned int bridge_num = dsa_port_bridge_num_get(dp);
+	bridge = READ_ONCE(dp->bridge);
+	br_dev = bridge ? bridge->dev : NULL;
+
+	if (dsa_xmit_fwd_offload(skb, bridge)) {
 		struct dsa_switch_tree *dst = dp->ds->dst;
 
 		cmd = DSA_CMD_FORWARD;
@@ -145,7 +148,7 @@ static struct sk_buff *dsa_xmit_ll(struct sk_buff *skb, struct net_device *dev,
 		 * packets on behalf of a virtual switch device with an index
 		 * past the physical switches.
 		 */
-		tag_dev = dst->last_switch + bridge_num;
+		tag_dev = dst->last_switch + bridge->num;
 		tag_port = 0;
 	} else {
 		cmd = DSA_CMD_FROM_CPU;
@@ -153,8 +156,6 @@ static struct sk_buff *dsa_xmit_ll(struct sk_buff *skb, struct net_device *dev,
 		tag_port = dp->index;
 	}
 
-	br_dev = dsa_port_bridge_dev_get(dp);
-
 	/* If frame is already 802.1Q tagged, we can convert it to a DSA
 	 * tag (avoiding a memmove), but only if the port is standalone
 	 * (in which case we always send FROM_CPU) or if the port's
diff --git a/net/dsa/tag_sja1105.c b/net/dsa/tag_sja1105.c
index bfe1f746f55be..127c65199dc28 100644
--- a/net/dsa/tag_sja1105.c
+++ b/net/dsa/tag_sja1105.c
@@ -209,11 +209,10 @@ static u16 sja1105_xmit_tpid(struct dsa_port *dp)
 }
 
 static struct sk_buff *sja1105_imprecise_xmit(struct sk_buff *skb,
-					      struct net_device *netdev)
+					      struct net_device *netdev,
+					      const struct dsa_bridge *bridge)
 {
 	struct dsa_port *dp = dsa_user_to_port(netdev);
-	unsigned int bridge_num = dsa_port_bridge_num_get(dp);
-	struct net_device *br = dsa_port_bridge_dev_get(dp);
 	u16 tx_vid;
 
 	/* If the port is under a VLAN-aware bridge, just slide the
@@ -222,14 +221,14 @@ static struct sk_buff *sja1105_imprecise_xmit(struct sk_buff *skb,
 	 * across the entire dst, and its VLANs cannot be shared with
 	 * any standalone port.
 	 */
-	if (br_vlan_enabled(br))
+	if (br_vlan_enabled(bridge->dev))
 		return skb;
 
 	/* If the port is under a VLAN-unaware bridge, use an imprecise
 	 * TX VLAN that targets the bridge's entire broadcast domain,
 	 * instead of just the specific port.
 	 */
-	tx_vid = dsa_tag_8021q_bridge_vid(bridge_num);
+	tx_vid = dsa_tag_8021q_bridge_vid(bridge->num);
 
 	return dsa_8021q_xmit(skb, netdev, sja1105_xmit_tpid(dp), tx_vid);
 }
@@ -268,12 +267,13 @@ static struct sk_buff *sja1105_xmit(struct sk_buff *skb,
 				    struct net_device *netdev)
 {
 	struct dsa_port *dp = dsa_user_to_port(netdev);
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
 	u16 queue_mapping = skb_get_queue_mapping(skb);
 	u8 pcp = netdev_txq_to_tc(netdev, queue_mapping);
 	u16 tx_vid = dsa_tag_8021q_standalone_vid(dp);
 
-	if (skb->offload_fwd_mark)
-		return sja1105_imprecise_xmit(skb, netdev);
+	if (dsa_xmit_fwd_offload(skb, bridge))
+		return sja1105_imprecise_xmit(skb, netdev, bridge);
 
 	/* Transmitting management traffic does not rely upon switch tagging,
 	 * but instead SPI-installed management routes. Part 2 of this
@@ -296,6 +296,7 @@ static struct sk_buff *sja1110_xmit(struct sk_buff *skb,
 {
 	struct sk_buff *clone = SJA1105_SKB_CB(skb)->clone;
 	struct dsa_port *dp = dsa_user_to_port(netdev);
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
 	u16 queue_mapping = skb_get_queue_mapping(skb);
 	u8 pcp = netdev_txq_to_tc(netdev, queue_mapping);
 	u16 tx_vid = dsa_tag_8021q_standalone_vid(dp);
@@ -303,8 +304,8 @@ static struct sk_buff *sja1110_xmit(struct sk_buff *skb,
 	__be16 *tx_header;
 	int trailer_pos;
 
-	if (skb->offload_fwd_mark)
-		return sja1105_imprecise_xmit(skb, netdev);
+	if (dsa_xmit_fwd_offload(skb, bridge))
+		return sja1105_imprecise_xmit(skb, netdev, bridge);
 
 	/* Transmitting control packets is done using in-band control
 	 * extensions, while data packets are transmitted using
diff --git a/net/dsa/tag_vsc73xx_8021q.c b/net/dsa/tag_vsc73xx_8021q.c
index f4736a1a7a0f0..3a11377811aa6 100644
--- a/net/dsa/tag_vsc73xx_8021q.c
+++ b/net/dsa/tag_vsc73xx_8021q.c
@@ -12,18 +12,16 @@ static struct sk_buff *
 vsc73xx_xmit(struct sk_buff *skb, struct net_device *netdev)
 {
 	struct dsa_port *dp = dsa_user_to_port(netdev);
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
 	u16 queue_mapping = skb_get_queue_mapping(skb);
 	u16 tx_vid = dsa_tag_8021q_standalone_vid(dp);
 	u8 pcp;
 
-	if (skb->offload_fwd_mark) {
-		unsigned int bridge_num = dsa_port_bridge_num_get(dp);
-		struct net_device *br = dsa_port_bridge_dev_get(dp);
-
-		if (br_vlan_enabled(br))
+	if (dsa_xmit_fwd_offload(skb, bridge)) {
+		if (br_vlan_enabled(bridge->dev))
 			return skb;
 
-		tx_vid = dsa_tag_8021q_bridge_vid(bridge_num);
+		tx_vid = dsa_tag_8021q_bridge_vid(bridge->num);
 	}
 
 	pcp = netdev_txq_to_tc(netdev, queue_mapping);
-- 
2.53.0

