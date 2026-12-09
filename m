Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785668;
	b=cXshU23a62sEWrWESWcZ53y5aqA+k/FgAIYuW0179giS8rb7eRjNqJVF8Lg8FV0SY3xB
	 M+m7baKoTohlUl6M4/xak9YfvYMBny64scnb6HQ2QBdyJOGRLkW9uVPy9fsg92TbSajs5
	 kUirMiyAj0WWEVuZnUaRIO2z945eOQUcxb2IuxIipUI51dU0ZvjzRKBWZO9AMKyK8JOiT
	 xjraRb5JGzRaOImIzSLOhsJKLkaozEVcgoW6P/3gIHHybR3HXmf5g62x6pOM1tLiVZBjn
	 tIZCypwtad8zY5P9jd5FDlUxB3mw16Yy9bKxTiiQ1tDP9BhV/rilhinimDkTmlEtPNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785668;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DQe6M9duWr8rtyBUvLAwlQONG+SKjUYts6Y6SfJvy6s=;
	b=fRLKx0e+dS1HQ6pF7BH3xLYcFVsPTu1lTJp9GuP51MoX2Kpsej4yBQ+y8LpW9JOCBlfP
	 qqx/5UtVzgDIGET+QUXTu0ySosMPm6KMqOK0PhnVQTGOHfTpJfT4zaTPNJhlXfFO+IkG4
	 D/cPZb25qmL0ftGuMVS7cU5ASO27HKcQfkRck7obn/CEyaGNc3oEmDZ9ZfLvyrzv5Fqnt
	 WMu0oLBB3HtlXXHaJ6U8EYLBUAlZtdDoqcd0nEMHYzfC3sPEYmf2DrEclFbr/yGYyGpw7
	 FwOI/o7BqYq/OEByL8X4WeJPnfzMq/3325CbJ1npoeHxNfRBgninKc+zwxNJqslziLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ox9/w1VO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC6E606A334;
	Wed,  9 Dec 2026 03:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ox9/w1VO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B5C41F0092B;
	Wed,  9 Dec 2026 03:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796785668;
	bh=DQe6M9duWr8rtyBUvLAwlQONG+SKjUYts6Y6SfJvy6s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ox9/w1VOoD44qE++950RsFEr7mXq3e7PYVfapn7SM7w60JZMPnfk0ql3wEZFt6EvA
	 LB3HmlWf5nNDCWT9fqHm9mcjd0kA5Ve+ZCuNAx0rCjnMNErrCuRT/s2+wwS2OxWEsc
	 ETTq4zu0/rTA4gjf7gX8VUkqQgDCsUXKdzlueG7d8T5eSnqYjIgs0WP3/rzSUdE1lv
	 VHdAJO6hUJyCMMfBiSbSp5Dfr/6IIw+wkZHPMHfJLrXwEbf11ruIPJLMuzcC476qTx
	 +gYCY3zhZ840abqT8J/3g0WKlqVtnZB2Q9mBoIHUVaUuEnOqwlzAXZ9gbeHggr3SSY
	 25un1NWmW+csg==
Subject: Re: [PATCH net v3 3/3] net: bridge: switchdev: clear the hwdom of a
 port that stops the offload
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: jiri@resnulli.us, razor@blackwall.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, vladimir.oltean@nxp.com,
 ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, daniel.machon@microchip.com,
 bridge@lists.linux.dev, netdev@vger.kernel.org, koral.ilgun@adtran.com
Date: Wed, 09 Dec 2026 03:07:47 +0000
Message-ID: <179678566708.3148.10457000931529697207@kernel.org>
In-Reply-To: <20261205024943.3657727-4-koralilgun@gmail.com>
References: <20261205024943.3657727-4-koralilgun@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Clearing the hwdom in nbp_switchdev_del() opens a window where
  the port has no hwdom but the switch still forwards in hardware.
- [Low] The commit message names only DSA (LAG leave and
  dsa_port_change_conduit()) and mlxsw (VXLAN) as drivers that unoffload…

--

net: bridge: switchdev: clear the hwdom of a port that stops the offload

This commit clears the hwdom of a bridge port when its last switchdev
offload stops while the port stays in the bridge. It also makes
nbp_switchdev_hwdom_set() skip ports without a hwdom. It replaces
nbp_switchdev_can_offload_tx_fwd() with nbp_switchdev_tx_fwd_hwdom(), and
the forwarding path now reads p->hwdom once with READ_ONCE().

> A switchdev driver can stop the offload of a bridge port while the port
> stays in the bridge. DSA does this when the last switch port leaves a
> LAG that stays a bridge port.

[ ... ]

> mlxsw does the same to a VXLAN bridge port when the
> last mlxsw port leaves the bridge.

[ ... ]

> When the last switch port leaves a LAG, the LAG now has no hwdom from
> dsa_port_pre_lag_leave() until dsa_port_lag_leave(), while the switch
> still forwards between the trunk and its other ports.

[Severity: Low]
The change is in the bridge core. Does it also reach other switchdev
drivers that unoffload a LAG which stays a bridge port?

ocelot seems to reach the same state. In PRECHANGEUPPER,
ocelot_netdevice_pre_lag_leave() unoffloads the bond:

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_netdevice_pre_lag_leave() {
    ...
	ocelot_netdevice_pre_bridge_leave(dev, bond);
    ...
}

That function calls switchdev_bridge_port_unoffload() with the bond as
brport_dev. Later, in CHANGEUPPER, ocelot_netdevice_lag_leave() calls
ocelot_netdevice_bridge_leave(). Until then ocelot keeps setting
offload_fwd_mark, because ocelot->ports[src_port]->bridge is still set.

lan966x does something similar on LAG leave in
lan966x_port_prechangeupper(), while the LAG stays a bridge port:

	switchdev_bridge_port_unoffload(brport_dev, port, NULL, NULL);

Could the changelog mention ocelot and lan966x? That would cover both the
leak fix and the new window in which the port has no hwdom.

> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 8de12d56452dc..52b51b8753f43 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c

[ ... ]

> @@ -305,8 +330,10 @@ static void nbp_switchdev_del(struct net_bridge_port *p)
>  	if (p->offload_count)
>  		return;
>  
> -	if (p->hwdom)
> +	if (p->hwdom) {
>  		nbp_switchdev_hwdom_put(p);
> +		WRITE_ONCE(p->hwdom, 0);
> +	}

[Severity: Medium]
Clearing the hwdom here happens while the switch is still forwarding in
hardware. Can that drop frames toward software-only bridge ports?

In dsa_port_change_conduit(), the port is unoffloaded before dp->bridge
is cleared:

net/dsa/port.c:dsa_port_change_conduit() {
    ...
	if (bridge_dev) {
		dsa_port_pre_bridge_leave(dp, bridge_dev);
		dsa_port_bridge_leave(dp, bridge_dev);
	}
    ...
}

Between those two calls, dsa_default_offload_fwd_mark() still does this:

	skb->offload_fwd_mark = !!(dp->bridge);

So frames received on the port still arrive with offload_fwd_mark set.
nbp_switchdev_frame_mark() now reads hwdom 0. It leaves src_hwdom at 0,
the value left by the cb memset in br_handle_frame(). Then
nbp_switchdev_allowed_egress() checks this:

	return !test_bit(hwdom, &cb->fwd_hwdoms) &&
		(!skb->offload_fwd_mark || cb->src_hwdom != hwdom);

The check is false for every egress port with hwdom 0, such as veth, tap
and plain NICs, so those frames are dropped. Ports of the same switch
with hwdom N pass the check. They get a software copy of a frame that the
hardware has already forwarded to them.

The other direction is also affected. A frame from another port of the
switch has src_hwdom N. Before this patch, such a frame was refused
toward this port, because the port kept hwdom N. Now it is sent again in
software through the port, while the hardware still forwards to it.

This looks reachable from dsa_port_change_conduit() and from the LAG
leave path. For bonding in xor/hash modes, the slave stays in
usable_slaves until bond_update_slave_arr() runs after the unlink.

The window covers the switchdev_bridge_port_unoffload() replays,
dsa_flush_workqueue() and switchdev_deferred_process(), all under RTNL.
Before this patch, the stale hwdom kept the filtering correct during this
window.

Would it work to treat src_hwdom == 0 as "not forwarded by hardware" in
nbp_switchdev_allowed_egress()? Another option is to ignore
offload_fwd_mark for an ingress port that has no hwdom.

The commit message also says:

  A frame from the trunk that the tagger marks with offload_fwd_mark, as
  tag_dsa does, gets no src_hwdom: the bridge refuses it toward each port
  without a hwdom

Is that reachable for a bonding LAG leave? __bond_release_one()
unregisters the rx_handler before the unlink:

drivers/net/bonding/bond_main.c:__bond_release_one() {
    ...
	netdev_rx_handler_unregister(slave_dev);

	if (BOND_MODE(bond) == BOND_MODE_8023AD)
		bond_3ad_unbind_slave(slave);

	bond_upper_dev_unlink(bond, slave);
    ...
}

So no trunk frames seem to reach the bridge through the bond during the
window. The ingress drops look reachable through dsa_port_change_conduit()
instead, where br_handle_frame stays installed on the port.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205024943.3657727-1-koralilgun%40gmail.com
