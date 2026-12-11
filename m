Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952997;
	b=kGlHvNbvsUXLuvUDYnWSxFP+z1555SA8f66fkXOgUOGn67RfxC6qAdcgS8gcl3fqn9sa
	 1iFV7N8ncxP6VPysk/N2JIpVEsYqegoVzulJxNCvHu0DwZQ9Tfu2HN7K44WgOer0feD8m
	 qAzVHGV6JL8q9GF0WW4PEmQPvDmhkPZUNDc9y/QEPWd111msQGr3AErFVJzrWxztmyR8e
	 RTgfePNw5QPr7k9C6cKXiIAvPUD82VSSE4RqvaEXcnO0bl96mSZDlR5gZLM/Whg8EMzde
	 ZjnZdYBaw1KcVV9+iORJmiZ+fQxpi+LG9WNiUlw1LIiAW1X34KFBgPPrRCwtOEQiYnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952997;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iZwX+lSqGa407+9GLF7Bh5xJPF/G2BhjCI2LgTLUDh4=;
	b=cYIoKIwnSQkf47ByuJfj72kr0tdlYQc5vvbi2X0LEost53m0jm69YlEno6apZSK+pWeH
	 H4P0mCmgGQ73IySSTWqBByw8seWuB5syN6FVZzJpiUlAsYfbQH0eFsjJrccLmaadCKnMj
	 Q7ZI1aAE8kuZWROyaTJnDqIBOdgEDCbdaAuuW6qnkONKJsUM1GpGe3I56NHIxOMd2Bawd
	 Cilb07QZs8cqUC69xA5P3t0EUwVQu7Zi1IiAfc17xMe92fIY8CgXndnDW5tqUd5WTvFzQ
	 BLR7S3GUj9ovi3o48mrzZniZPwM+WOBF/YX711B/GBZ/8aZkXi3285Sh6xFGCvGldhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOzULmRb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F846606A325;
	Fri, 11 Dec 2026 01:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOzULmRb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54241F0092B;
	Fri, 11 Dec 2026 01:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796952996;
	bh=iZwX+lSqGa407+9GLF7Bh5xJPF/G2BhjCI2LgTLUDh4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JOzULmRbqYvHeXpaOdwO6cC3I6EJGwAKJOUDZtyDGy2ZHYtPYUl1512xf1vkTJ/Js
	 L93LEYGj0DlqWtRtKU0AqDn+Q5rmNaFJxOyP/Ebrn+y2/It6l7vn8ExXn8ntGQSFe3
	 pKSTe+fL4f1BA4vfG69/SoqHwL5074M3ENOvtuvNaKVW3qmISh+lhx452ATVxr30jg
	 vFPeDfkp4nQ0+pJiWNt9McfO597lGQ1GoS+O4dzAPXRJq9cPnQDNx9Y3PQOKu2RG8u
	 L3JwyS+NRvVMgCAmEmFtp8hfy/b9gwZ8mtVvVd+CjzBMcQMwTWUFNqJtwbo6It0/8A
	 Nkd2yo5Gf8DWw==
Subject: Re: [PATCH net v4 2/4] net: mscc: ocelot: fix the error check of the
 bridged LAG join
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: jiri@resnulli.us, vladimir.oltean@nxp.com, razor@blackwall.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, alexandre.belloni@bootlin.com,
 bridge@lists.linux.dev, netdev@vger.kernel.org, koral.ilgun@adtran.com
Date: Fri, 11 Dec 2026 01:36:35 +0000
Message-ID: <179695299519.3148.12469764889460580676@kernel.org>
In-Reply-To: <20261210010815.1596371-3-koralilgun@gmail.com>
References: <20261210010815.1596371-3-koralilgun@gmail.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patched loop in ocelot_netdevice_lag_changeupper()
  (drivers/net/ethernet/mscc/ocelot_net.c:1558-1567) still casts…
- [High] Before this patch, ocelot_netdevice_lag_changeupper() always
  returned after the first lower, so a failure on a later LAG member…
- [Medium] When an offloaded LAG leaves a bridge,
  ocelot_netdevice_lag_changeupper() runs on the unlink CHANGEUPPER.

--

net: mscc: ocelot: fix the error check of the bridged LAG join

This patch changes ocelot_netdevice_lag_changeupper() so it runs
notifier_to_errno() on the value from ocelot_netdevice_changeupper()
before testing it, and returns that notifier value unchanged on error.
Before the patch, any NOTIFY_OK result ended the loop after the first
lower port, and an error was converted with notifier_from_errno() twice.

> diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
> index 4d45e136f08f5..bf41754698315 100644
> --- a/drivers/net/ethernet/mscc/ocelot_net.c
> +++ b/drivers/net/ethernet/mscc/ocelot_net.c
> @@ -1563,8 +1563,8 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
>  			return NOTIFY_OK;
>  
>  		err = ocelot_netdevice_changeupper(lower, dev, info);
> -		if (err)
> -			return notifier_from_errno(err);
> +		if (notifier_to_errno(err))
> +			return err;

[Severity: High]
The loop now goes past the first lower. Can it read a lower that is not
an ocelot port through the wrong private type? Earlier in the loop:

	netdev_for_each_lower_dev(dev, lower, iter) {
		struct ocelot_port_private *priv = netdev_priv(lower);
		struct ocelot_port *ocelot_port = &priv->port;

		if (ocelot_port->bond != dev)
			return NOTIFY_OK;

Nothing calls ocelot_netdevice_dev_check(lower) here.
ocelot_port_lag_join() only checks for NETDEV_LAG_TX_TYPE_HASH, so it
accepts a hash bond built as [swp0, dummy0, swp1]. dummy0 is allocated
with alloc_netdev(0, ...), so reading port.bond runs past the
counted_by(priv_len) allocation.

That value is normally not equal to dev. The walk then returns NOTIFY_OK,
and swp1 never runs ocelot_netdevice_bridge_join(). Isn't that the same
offload imbalance the commit message describes?

bond [swp0, dummy0, swp1] joins br0
  swp0: bridge_join -> switchdev_bridge_port_offload(), offload_count = 1
  dummy0: return NOTIFY_OK, swp1 is skipped
swp1 leaves the bond
  ocelot_netdevice_pre_lag_leave()->ocelot_netdevice_pre_bridge_leave()
    -> switchdev_bridge_port_unoffload(), offload_count = 0
swp0 leaves the bond
  nbp_switchdev_del()
    WARN_ON(!p->offload_count)

A software LAG seems to reach the same WARN. Take an active-backup bond
of ocelot ports under a bridge. ocelot_port_lag_join() returns
-EOPNOTSUPP, so ocelot_port->bond stays NULL. The loop then returns
NOTIFY_OK on the first lower and nothing is offloaded. But
ocelot_netdevice_pre_lag_leave() still unoffloads whenever a bridge is
above the bond:

static void ocelot_netdevice_pre_lag_leave(struct net_device *dev,
					   struct net_device *bond)
{
	...
	bridge_dev = netdev_master_upper_dev_get(bond);
	if (!bridge_dev || !netif_is_bridge_master(bridge_dev))
		return;

	ocelot_netdevice_pre_bridge_leave(dev, bond);
}

So the first port that leaves the bond hits WARN_ON(!p->offload_count)
in nbp_switchdev_del().

For comparison, dsa_user_lag_changeupper() in net/dsa/user.c skips these
lowers:

		if (!dsa_user_dev_check(lower))
			continue;
		dp = dsa_user_to_port(lower);
		if (!dp->lag)
			continue;

Should the ocelot loop also call ocelot_netdevice_dev_check() for each
lower and use continue? And should ocelot_netdevice_pre_lag_leave() only
unoffload when this port actually offloaded the bond?

The later bridge patches in this series don't touch ocelot_net.c, so the
problem is still there at the end of the series.

[Severity: High]
Before this patch the loop always returned after the first lower, so a
later member never got to fail here. Now later members run
ocelot_netdevice_bridge_join(). If member k >= 2 fails, what undoes the
members that already joined?

A later member can fail on its own in several ways:

- -ENOMEM from the GFP_ATOMIC kmemdup() in br_switchdev_mdb_queue_one()
  during the switchdev replay
- an allocation failure in the VLAN code
- -EBUSY from ocelot_switchdev_sync()->ocelot_port_vlan_filtering() when
  that port has a VCAP IS1 vid_replace rule

On failure, __netdev_upper_dev_link() rolls back the adjacency without
sending an unlinking CHANGEUPPER. br_add_if() then frees the nbp from its
error path without calling nbp_switchdev_del():

	err = netdev_master_upper_dev_link(dev, br->dev, NULL, NULL, extack);
	if (err)
		goto err5;

If the first member allocated a new hwdom, does that bit stay set in
br->busy_hwdoms for good?

The first member also keeps all of this:

- ocelot_port->bridge = br, with no reference held
- its bit in ocelot->bridges
- the hardware forwarding mask, pvid, STP state and brport flags

When that member later leaves the bond, ocelot_netdevice_lag_leave()
finds no bridge above the bond and skips ocelot_netdevice_bridge_leave().
None of this state is ever cleared.

If br0 is then deleted, can ocelot_single_vlan_aware_bridge() read freed
memory?

	if (!ocelot_port || !ocelot_port->bridge ||
	    !br_vlan_enabled(ocelot_port->bridge))

It walks all ports on any later ocelot bridge join or VLAN filtering
change. br_vlan_enabled() would then read netdev_priv() of the freed
bridge net_device.

The commit message acknowledges this:

    An error on a later port still
    returns without an undo for the ports that already joined, as before the
    commit in the Fixes tag. br_add_if() then frees the bridge port of the
    LAG with the offload of the first port, and the first port keeps its
    bridge state in ocelot.

However, this patch is what makes the path reachable again, and the later
patches in the series don't change ocelot_net.c or the br_add_if() error
path. Should the linking direction undo the members that already joined
when a later one fails?

[Severity: Medium]
The same early return also applies to the unlinking CHANGEUPPER. If
ocelot_netdevice_bridge_leave() fails for one member, are the rest left
in the hardware bridge?

static int ocelot_netdevice_bridge_leave(...)
{
	...
	err = ocelot_switchdev_unsync(ocelot, port);
	if (err)
		return err;

	ocelot_port_bridge_leave(ocelot, port, bridge);
	ocelot_bridge_num_put(ocelot, bridge, bridge_num);
	...
}

ocelot_switchdev_unsync() calls ocelot_port_vlan_filtering(ocelot, port,
false, NULL). That returns -EBUSY when the port has a VCAP IS1
vid_replace rule. ocelot_flower_parse_ingress_vlan_modify() only requires
vlan_aware, so a LAG member can get such a rule while the LAG is in a
VLAN-aware bridge.

If the first member fails this way, the other members never run
ocelot_port_bridge_leave() or ocelot_bridge_num_put().
__netdev_upper_dev_unlink() ignores the notifier result, so the LAG still
leaves the software bridge.

Those members keep ocelot_port->bridge, vlan_aware and bridge_num.
ocelot_apply_bridge_fwd_mask() then keeps them in the hardware forwarding
domain of a bridge the LAG has already left. If that bridge is deleted,
br_vlan_enabled() in ocelot_single_vlan_aware_bridge() reads the same
stale pointer.

Before this patch the later members never joined the hardware bridge, so
only the first member could be left stale this way.

Since an unlink can't be vetoed, should the unlink direction keep walking
all members and only report the error at the end?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210010815.1596371-1-koralilgun%40gmail.com
