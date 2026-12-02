Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215126;
	b=VpItYB/X/qkh8hDEwL5wbPe5vrtxinbutHN9cPeyA5v7cibCeN6sTaXUBkWauX7UnMjG
	 vZU61Yre628INoEPPrRbt3rnTRuZ3I5HR72gp0RLTWpWGCT7QEUSWhy+Eu9Ln7irjyZR5
	 ovkTSXCUzpUtlm+KRGgBRdb4R73Vq5z4sLlSeYGNY2JQXhc2k+pYwHFvt/WQ5UPkh7rZT
	 Y8DYBiDb3uimtzWN7s5mQmIfVXsUlq1NKkzCYJr8l4qTzpjSxAtnpuRQPwfLHk38/by7B
	 Ort+FaK1sx8ZDE20Aes2Iu3o1IAYh4jG8EMdBUEbmDscPu5RXHG2NRVW4ljRrRVadEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215126;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BoA1NPSxzEzvWbaxZOJfuxjSg+1fvOq11oOHqnIBahE=;
	b=XWzh8/6RP7iKqjm7UM1/u92JSl9TMj3qa9LXgD/rTz1T8c6IAql2vOVQgQV9tguGED/J
	 Kbf8tr+NFNwIJSglcnJcWV4wDh1X2s48ww2ELoAbKfOn0m7rYk6bq4w/BHnBGAqQ6IOij
	 eOKBRQngLyp4NuNsv9KS0IEfGNrYGdKxT4PsjxHbf9QMTUf30/r70MBELw6t7JU9WjeGS
	 i8VAUdvyoZyjpSsODuX+9RiLuwLqt8mIEOKuBgmFidIcmm4Tw/SB78/cIEQU+aLnrARS+
	 Bx8O6nORiVQ6yA0dqJxY22F1kycHkeU0phOdZBQ0OjTbILjc8tHE8t4EHQHfKUHeu4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=yHNTmNRj;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888D9606A33C
	for <bridge@lists.linux.dev>; Wed,  2 Dec 2026 12:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 888D9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=yHNTmNRj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796215118; x=1827751118;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nm6XFW0o1F+F2RL+blbMm0lZzDU/+FENlOatk161uKU=;
  b=yHNTmNRjEHO66dzCvgPBb/Tm0tCQ8vivwRWZXmmSao9fV7j8xSm+q7gf
   SSix2kz9fwcneetcnGVt9/YYYxDOG3t0p5yeD4qfJEY5/kzUuq7tIVeIU
   afA0VQREOjCm4BQ9/+Nj79WSKmBVKka1reysbuBXuiRjAIb6+HXFCfwZE
   PH201WQnYKP/UiByrjk/NpEbEAGnaemrmTlC294cCDsqnD0xwdoPoTK07
   LcYNVTNgi6+mFxt5vNotIaHus5N6lzDNpUDZVZm/RYpXKtMk9dyDGRrPG
   hvyuC08Pi2WrUcLrSlgw9oru/l6xGUIrJdWo+mGY7eeipnCjSxCA4Utwx
   g==;
X-CSE-ConnectionGUID: t5Aj7KsgS8aqt1qF0ApZoQ==
X-CSE-MsgGUID: JpG1EVZjRmi8a28iO65/Ng==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="66363257"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 05:38:31 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 2 Dec 2026 05:38:31 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 2 Dec 2026 05:38:28 -0700
Date: Wed, 2 Dec 2026 13:38:28 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Koral Ilgun <koralilgun@gmail.com>
CC: Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel
	<idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, Vladimir Oltean <vladimir.oltean@nxp.com>, Ioana Ciornei
	<ioana.ciornei@nxp.com>, Andrew Lunn <andrew@lunn.ch>,
	<bridge@lists.linux.dev>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net] net: bridge: switchdev: clear the hwdom of a port
 that stops the offload
Message-ID: <20261202123828.3dcba7xv7hah56yz@DEN-DL-M70577.microsemi.net>
References: <20261124011639.990261-1-koralilgun@gmail.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261124011639.990261-1-koralilgun@gmail.com>

Hi Koral,

> From: Koral Ilgun <koral.ilgun@adtran.com>
> 
> A switchdev driver can stop the offload of a bridge port while the port
> stays in the bridge. DSA does this when the last switch port leaves a
> LAG that stays a bridge port. nbp_switchdev_del() then keeps the hwdom
> of the port, and nbp_switchdev_hwdom_put() finds the port itself in the
> port list, so the hwdom also stays busy. If the other ports with that
> hwdom leave the bridge before the port, nothing releases the hwdom.
> dsa_port_change_conduit() leaves a port in the same state when its new
> offload fails.
> 
> After BR_HWDOM_MAX - 1 such leaks, nbp_switchdev_hwdom_set() returns
> -EBUSY for a port that needs a new hwdom, so the first port of a switch
> cannot join the bridge. While the stale hwdom stays,
> nbp_switchdev_allowed_egress() also refuses the port for each frame that
> another port of the switch forwarded in hardware, although the switch no
> longer forwards to the port.
> 
> Clear the hwdom when the last offload of the port stops. Make
> nbp_switchdev_hwdom_set() skip a port without a hwdom, so that a port
> does not take hwdom 0 from itself or from another port that stopped the
> offload. The skip also fixes a LAG that is already a bridge port when
> its first switch port joins: nbp_switchdev_hwdom_set() can find the LAG
> itself in the list and give it hwdom 0. The bridge then refuses each port
> without a hwdom for a frame from the LAG with offload_fwd_mark, and a
> later port of the same switch copies hwdom 0.
> 
> During a LAG leave, the LAG now has no hwdom from
> dsa_port_pre_lag_leave() until dsa_port_lag_leave(), while the switch
> still forwards to the leaving port. A frame that the switch already
> forwarded can then also go out through the LAG. The window lasts for
> one RTNL operation.
> 
> The forwarding path reads the hwdom under RCU only, and
> nbp_switchdev_del() clears the hwdom before BR_TX_FWD_OFFLOAD. A reader
> can now see the flag with hwdom 0, and would then mark the frame for TX
> forwarding offload to a port that stopped the offload, or set bit 0 of
> fwd_hwdoms. Replace nbp_switchdev_can_offload_tx_fwd() with
> nbp_switchdev_tx_fwd_hwdom(), which reads the hwdom once and returns 0
> for a port without one, so that each caller uses the value of one read.
> 
> The fault was first seen on a downstream kernel. An out-of-tree DSA
> feature there stops the offload of an isolated bridge port while the
> port stays in the bridge, and frames to that port were lost. Mainline
> has no such feature. An AI code review agent then read the mainline
> source and found that the LAG case above reaches the same state.
> 
> Only the hwdom leak was reproduced on mainline. The egress refusal, the
> self match in nbp_switchdev_hwdom_set() and the reader race come from a
> read of the source.
> 
> The leak was reproduced in a VM on dsa_loop, with a local change that
> adds empty port_lag_join and port_lag_leave ops to dsa_loop:
> 
>   ip link add br0 type bridge
>   for i in $(seq 70); do
>     ip link add bond1 type bond mode balance-xor
>     ip link set bond1 master br0
>     ip link set lan2 master br0 || break
>     ip link set lan1 down; ip link set lan1 master bond1
>     ip link set lan2 nomaster; ip link set lan1 nomaster
>     ip link del bond1
>   done
> 
> Without the fix, the join of lan2 fails with EBUSY in round 64. With
> the fix, all 70 rounds pass. No kernel selftest ran, and no frame
> went through the bridge in the test.
> 
> This patch was prepared with Claude Code (Anthropic). It wrote the
> code change, this changelog and the reproducer, and ran the tests in
> the VM, under my direction; a separate model instance reviewed the
> patch. I reviewed the result and checked the test output.
> 
> Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
> Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
> ---
> Test: net/main 5677cf0e039b plus the dsa_loop change named above,
> x86_64 in QEMU (TCG), dsa_loop with tag protocol none. Without the fix
> the join fails in round 64; with the fix all 70 rounds pass, with no
> WARNING or BUG in the log. W=1 builds of net/bridge/ with
> allmodconfig, allyesconfig and an x86_64_defconfig-based config, and
> sparse (C=2), show no new warnings. net/bridge and net/dsa did not
> change between the tested base and 639a75a3539f.
> 
> Not tested: a frame through the bridge, so also the egress refusal,
> the TX forwarding offload path (mv88e6xxx, tag_8021q) and the LAG
> leave window; dsa_port_change_conduit(); other drivers that call
> switchdev_bridge_port_unoffload() (mlxsw, ocelot, lan966x, prestera,
> dpaa2-switch, sparx5, rocker, am65-cpsw-nuss, cpsw_new); team; the
> kernel selftests; lockdep, KASAN and KCSAN.
> 
> nbp_switchdev_frame_mark() and nbp_switchdev_allowed_egress() keep
> plain reads of p->hwdom: each mix of the old and the new hwdom gives
> the result of one of the two states.
> 
> Stable: the patch does not apply before v7.2, because of f76ae12b6ba3
> ("net: bridge: use atomic ops to read/change p->flags (III)"). Older
> trees need a backport of the first hunk.
> 
>  net/bridge/br_switchdev.c | 56 ++++++++++++++++++++++++++++-----------
>  1 file changed, 40 insertions(+), 16 deletions(-)
> 
> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 10f3aea6a1f8..7b368fa82f76 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c
> @@ -11,17 +11,33 @@
>  
>  static struct static_key_false br_switchdev_tx_fwd_offload;
>  
> -static bool nbp_switchdev_can_offload_tx_fwd(const struct net_bridge_port *p,
> -					     const struct sk_buff *skb)
> +/*
> + * Returns the hwdom of the egress port if the frame can use TX forwarding
> + * offload to it, or 0.
> + */
> +static int nbp_switchdev_tx_fwd_hwdom(const struct net_bridge_port *p,
> +				      const struct sk_buff *skb)
>  {
> +	int hwdom;
> +
>  	if (!static_branch_unlikely(&br_switchdev_tx_fwd_offload))
> -		return false;
> +		return 0;
>  
>  	if (br_multicast_igmp_type(skb))
> -		return false;
> +		return 0;
> +
> +	if (!test_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags))
> +		return 0;
> +
> +	/*
> +	 * nbp_switchdev_del() clears the hwdom before the flag, while the
> +	 * port can stay in the bridge.
> +	 */
> +	hwdom = READ_ONCE(p->hwdom);
> +	if (hwdom == BR_INPUT_SKB_CB(skb)->src_hwdom)
> +		return 0;
>  
> -	return test_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags) &&
> -	       (p->hwdom != BR_INPUT_SKB_CB(skb)->src_hwdom);
> +	return hwdom;
>  }
>  
>  bool br_switchdev_frame_uses_tx_fwd_offload(struct sk_buff *skb)
> @@ -41,7 +57,7 @@ void br_switchdev_frame_set_offload_fwd_mark(struct sk_buff *skb)
>  void nbp_switchdev_frame_mark_tx_fwd_offload(const struct net_bridge_port *p,
>  					     struct sk_buff *skb)
>  {
> -	if (nbp_switchdev_can_offload_tx_fwd(p, skb))
> +	if (nbp_switchdev_tx_fwd_hwdom(p, skb))
>  		BR_INPUT_SKB_CB(skb)->tx_fwd_offload = true;
>  }
>  
> @@ -53,8 +69,10 @@ void nbp_switchdev_frame_mark_tx_fwd_offload(const struct net_bridge_port *p,
>  void nbp_switchdev_frame_mark_tx_fwd_to_hwdom(const struct net_bridge_port *p,
>  					      struct sk_buff *skb)
>  {
> -	if (nbp_switchdev_can_offload_tx_fwd(p, skb))
> -		set_bit(p->hwdom, &BR_INPUT_SKB_CB(skb)->fwd_hwdoms);
> +	int hwdom = nbp_switchdev_tx_fwd_hwdom(p, skb);
> +
> +	if (hwdom)
> +		set_bit(hwdom, &BR_INPUT_SKB_CB(skb)->fwd_hwdoms);
>  }
>  
>  void nbp_switchdev_frame_mark(const struct net_bridge_port *p,
> @@ -221,10 +239,14 @@ static int nbp_switchdev_hwdom_set(struct net_bridge_port *joining)
>  	struct net_bridge_port *p;
>  	int hwdom;
>  
> -	/* joining is yet to be added to the port list. */
> +	/*
> +	 * joining can already be in the port list, and so can another port
> +	 * that stopped the offload but stays a member. Both have no hwdom.
> +	 */
>  	list_for_each_entry(p, &br->port_list, list) {
> -		if (netdev_phys_item_id_same(&joining->ppid, &p->ppid)) {
> -			joining->hwdom = p->hwdom;
> +		if (p->hwdom &&
> +		    netdev_phys_item_id_same(&joining->ppid, &p->ppid)) {
> +			WRITE_ONCE(joining->hwdom, p->hwdom);
>  			return 0;
>  		}
>  	}
> @@ -234,7 +256,7 @@ static int nbp_switchdev_hwdom_set(struct net_bridge_port *joining)
>  		return -EBUSY;
>  
>  	set_bit(hwdom, &br->busy_hwdoms);
> -	joining->hwdom = hwdom;
> +	WRITE_ONCE(joining->hwdom, hwdom);
>  	return 0;
>  }
>  
> @@ -243,9 +265,9 @@ static void nbp_switchdev_hwdom_put(struct net_bridge_port *leaving)
>  	struct net_bridge *br = leaving->br;
>  	struct net_bridge_port *p;
>  
> -	/* leaving is no longer in the port list. */
> +	/* leaving is still in the port list if it stays a member. */
>  	list_for_each_entry(p, &br->port_list, list) {
> -		if (p->hwdom == leaving->hwdom)
> +		if (p != leaving && p->hwdom == leaving->hwdom)
>  			return;
>  	}
>  
> @@ -304,8 +326,10 @@ static void nbp_switchdev_del(struct net_bridge_port *p)
>  	if (p->offload_count)
>  		return;
>  
> -	if (p->hwdom)
> +	if (p->hwdom) {
>  		nbp_switchdev_hwdom_put(p);
> +		WRITE_ONCE(p->hwdom, 0);
> +	}
>  
>  	if (test_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags)) {
>  		clear_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags);
> 
> base-commit: 639a75a3539f621e4437ffeec7ab51bf8a1fb170
> -- 
> 2.43.0
>

This fix caught my attention as I am preparing a LAG series for
sparx5/lan969x. The issue reproduces on lan969x and is gone with the
fix.

Sashiko flagged a few issues. One of them is a new bug that lan966x can
hit, but it would take real effort to trigger. Still, it looks like a
cheap fix.

/Daniel
