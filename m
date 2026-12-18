Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585146;
	b=QidXmuQ5DEFhuMr5mImfw/Rwr6Xu5smbFLiNNtGFsQjgO5uXvpDWHL9LdYkC2+nCRTty
	 umSaIectlI6pE3vqvj2NrJ1svQnmw9B/JunFjdBJdIgRZ1H43Wlx4Yryvf4NE+/6Is5hA
	 a1tkIXkv2ZR2HbyMDOKJbme4XJFVWch+jHHCu99zS1kG/g3TFiV64Takf/f+iDYSU8JtJ
	 CYZoO74VwMoRe0ejU5/WbWrUWKT+cC4vMS3qvhP21MHOdQDUvriRvwjgXs0nG6+GNxF30
	 o+051BvUjRGaqNdq95JOSL3ClCKNkWHJFJxr1y0X3LTddfpYskxMyWxsGQgShrPyegw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J/0SE+fLPieBLgKMCP2LZcG1muDJ4zHuy6DgCFlAm3Y=;
	b=zhyMDMxWLKf2zd2AOlgSHmkmaf4FpJymX2eyNnnyMzyCkJ1MqRif+bMdKjwjXK2IP3Hr
	 q6Z737KIFX0vfHCi3ou95NvGFyA6spD/Ibz/aJ25tfYkcbuCEsUVZlacsL4qhtSsWRr6b
	 rpSgIwS+nTTOGrhRQhJqH/R6BkqaEGcgy75XY9u5vyauo8lJgNipC1mJ4zLlFO1UbZeWT
	 SwZTsefdNa5Yz1NjuVwa7szlfCXey03WSDQtGVV9nMmIfeWBdf3/76EzefDNkQLbDf8ND
	 ypM1D7QvjZkSjEA3xXcLakTV2/O2mQYquLrpdXAyMMsJ1EY2n49jLvpVtsYtsq3Q3xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="hROl2X3/";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEA0606A33E
	for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 09:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEA0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hROl2X3/
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so1993629a12.3
        for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 01:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797585144; x=1798189944; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/0SE+fLPieBLgKMCP2LZcG1muDJ4zHuy6DgCFlAm3Y=;
        b=hROl2X3/QGrfMKTLVWY53uh6nBhd5UYppNtqoAR4qJvEA6KZwVmwqLOyho49e1ZEk0
         przGhy9X4vDXmjQViEAC/OBZG7CUADaAS/cJuP5tzz34z9LV8iu9z8Lm3+plRRbI5c15
         WzsIeEFTfYakgsexvOpM9O7/qH4qhVKSQiT5tUs47Nl16Cws3LnsY24Jz4GfcCuW15bF
         fJLhWrBOA+IJ5auoDalWNBVXQZih0KcjSCUdiFf887nW/h7iOC8nrp1d1F9X1syVMPSq
         SKa6mZJgc4vZBqaxqfeckU0sb3ym5gLsIbjsAsUd59oLjy/IjqMwqZo03AD+wt2DiLbQ
         BO+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585144; x=1798189944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J/0SE+fLPieBLgKMCP2LZcG1muDJ4zHuy6DgCFlAm3Y=;
        b=pAcfFxjZxHQozuOxqRRzabK536Cz/+Y8/7adf8LJR5YTmbsoWHPQgqCGq2WYr2t2fE
         0prq6dgm3MfmH3B2co7M2ha1HLoV67BtMDIXhxAkY7ITADl82QlNor0HS5+J8nQj45Wk
         77OWhgJqNS9WPTo1z+RJedpfG7gct+i8DjoHO6fRDnc2+aA7J+F7nW+58ggteRJ7LSJc
         P6e9tz36P4fKDwb+k1Phr6O+O72EpBXDdK36kCFRjly20KOpYSGqBYBt0TimpkOrY7dk
         u/wMt57XbIz4Ij9h+rw29Mh5MtdfEIIGcp5mK4fByh0JYx+8qOZelQL0O1dkwJvhflzm
         qjgA==
X-Forwarded-Encrypted: i=1; AL+hErFWgimz4xppyiMe/ASUK8eEhqLme4boDBjBIWCVPhzf6327pUYsRMs/lolJYhrKi3MSJE2F9yA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEWqXde9h19FS4rFSk+es7LfbJw42GaE74piPEt1qMrCCdFyDfH
	tT+rkm4tEGgROOYMWIushptAowU/c2YWKE/vwzriYyZ83IPTc0qp2u30a9q3+kpgUg==
X-Gm-Gg: AZFdTZcJyMcpL2kSJFbljLEReYF2fl1tnTGY6N4bFE4jBdaXspP6V+wbJFq9I+2BJsJ
	yBoNKv2u6PCU3fAnxPSoifNqYpunGd9EXWCttPbu6AoJHWKuswJPpgJTyDwiXEYbezCcrurgAYL
	2ud5Rt5e9VE92DX1wGviWomGzN3XgQDqMajwi9RvncwCffvzv98rnfIgVc0tLNgN6eZ4/xuWim9
	+t4CGlxDA+K603jhon/qXVcfKaDoRSyaM5E3/fsZ6+tEYRX7ckiYpww85f2m5FsTBb+w4NrTgKa
	ha8kJHtMUkuDE50p0l1CpFfDxsKeOsZmpB/XA/hv6i/vQCx5X/inyXhwHJQYaYjnFnH1l9Hwqx8
	LFzJSKkVKC4mmlZ+NBcDmlDZHxqpKDzPMC9K4/Oe5XzC46toTakmBhLXuom/g65UyDUNkCBCn48
	OSW5/7LVjolOQwggjjcCHXAulkomUgkf0+NJYPx+cRL9g+3AS1EcsEFtmsg13rTJP+smniywtQs
	PfK00PxrHWW6xkA6VhE/7U4Odu5w9NJoe9s/J9vbXbz8QbqX8A5awZ0s+KmVYIw1y0dVOfDtmJU
	LegvxgDAkFskZlrYWXtjBFz4kJi43VGHTbfLh6gVzrzAASAD/W5Yc8wmFcG4sJokEvyhCkrtMi5
	uuY2O89/OD+X286W2GQ/8KtspGonT6M2XZPIhNLWGIYCodCL4fNn1DuRT41UqhbHpGPk8r4fKUx
	P1IAty6Vl8pkGsjiOswqA/iwVDyztYWNHS6LqkYGYIo25VHl7dWZxM4/bHdFpsklzIh5pjJuZ9C
	Gx3TxMjIVdVlUKqJQgtwFAuO+4tJSJ/8ch/CKU9yZlitGN1iID0fgVPpMKgg2cdB7PDfiIu3SHd
	NCAcxtWhbB0cyk3ZuppIquzxIYR00puHy2zQI227fbMy9DWzotAt3XysbqOxNh9Pjc157BjeKj3
	7P5OsMiSNpg==
X-Received: by 2002:a05:6402:2809:b0:6bb:6df:1fbc with SMTP id 4fb4d7f45d1cf-6cb350a1ebcmr2530930a12.18.1797585144227;
        Fri, 18 Dec 2026 01:12:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3757851a12.31.2026.12.18.01.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:23 -0800 (PST)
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
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net-next v5 4/4] net: dsa: forward a marked frame only while its port is in a bridge
Date: Fri, 18 Dec 2026 10:12:19 +0100
Message-ID: <20261218091219.1546567-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218091219.1546567-1-julius@bairaktaris.de>
References: <20261218091219.1546567-1-julius@bairaktaris.de>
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

With the previous patch, the bridge marks frames for TX forwarding
offload only on a port whose bridge has a number, so the frames it
marks are forwarded as before.

Two cases remain. A marked frame that is still queued when its port
joins another bridge is forwarded in the domain of that bridge, and a
frame received on a bridged port and redirected by tc to a port in a
bridge that has a number is forwarded in that bridge's domain instead
of only to that port. The tagger cannot tell either mark from one the
bridge set; that needs the queued frames dropped when the port's TX
forwarding offload ends, and the mark cleared where a received frame is
sent without the bridge, which this change does not do.

The taggers build these tags since
commit d82f8ab0d874 ("net: dsa: tag_dsa: offload the bridge forwarding
process"), commit b6ad86e6ad6c ("net: dsa: sja1105: add bridge TX data
plane offload based on tag_8021q") and commit 6c87e1a47928 ("net: dsa:
vsc73xx: introduce tag 8021q for vsc73xx").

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

On net-next with this series the leave and redirect cases ran again in
3 boots each with the same results and no KASAN report.

v5:
- The message and the comment of dsa_xmit_fwd_offload() say again that
  the bridge marks frames for TX forwarding offload only on a port whose
  bridge has a number. Patch 3 makes that hold for mv88e6xxx, where the
  one marked flood of a bridge without a number reached only one port
  with v4 (hosted Sashiko review of v4, Medium, forwarded by Willem de
  Bruijn).
- Rebased on net-next, beside dsa_link_local_offload_fwd_mark() in
  tag.h.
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
v4: https://lore.kernel.org/all/20261206092438.95580-4-julius@bairaktaris.de/
v3: https://lore.kernel.org/all/20261204222045.214014-4-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128133503.3887987-4-julius@bairaktaris.de/ (new in v2)

 net/dsa/tag.h               | 14 ++++++++++++++
 net/dsa/tag_dsa.c           | 11 ++++++-----
 net/dsa/tag_sja1105.c       | 19 ++++++++++---------
 net/dsa/tag_vsc73xx_8021q.c | 10 ++++------
 4 files changed, 34 insertions(+), 20 deletions(-)

diff --git a/net/dsa/tag.h b/net/dsa/tag.h
index d60506de040b6..89685c5c86925 100644
--- a/net/dsa/tag.h
+++ b/net/dsa/tag.h
@@ -266,6 +266,20 @@ static inline void dsa_link_local_offload_fwd_mark(struct sk_buff *skb,
 	dsa_default_offload_fwd_mark(skb);
 }
 
+/* Whether the switch is to forward @skb on behalf of @bridge, the bridge of
+ * the user port as the tagger read it, once: only when the frame is marked
+ * and the port is in a bridge that has a number. Besides the bridge's mark for
+ * TX forwarding offload, which DSA grants only for a bridge that has a number,
+ * the frame can carry one set before its port left the bridge, or one set on
+ * reception and kept by a redirect. A frame that is not forwarded on behalf of
+ * the bridge goes to the port the stack chose.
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

