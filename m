Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124048;
	b=Dts6DTum4VP5F7QYdfyudih8TEaefKwE6kW8UU6JCIxATRuPLzCErlBOl7GQrguXekLV
	 0vSgMmvVSqOc+e/0W3ewAcfihy9IuA8L43WlOzXaoybT34MTZK1unCGB+XFRwF0qYdAVm
	 /m7UyTcjoDNl2dkWmlS1kunPjdlW+oWsbEet9qXp2FZo38Nffo21ink787axmPCH7upL3
	 grXrc6LXFq7XKirl4lG2aBu+zc2ewYlKU+Mrrq8/yWpbAPlEDRkWPFDgrgEgjbVwDSLi4
	 9SqZtxBoAEyuKO5G4u3XTOeCcZweK2wFg/EkkW94Nn4TUfzK1FOqznk3Hf+yhNyrr7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124048;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Yzjk4q4u/Um/heInOIcBj7T5sxPItjW6GC8E14N19yA=;
	b=KhOQVykW45ixBwbVMNxYhNc5Noh/fJLFbcOKAuqi4qaqdIMd5lPSb0LX2VRf41h1/K0i
	 r6beE0eRNR42Gwvp+7FvCtj1WnNkw9hQ2jVmAQSi7IDLVj8u7eNPCGnIZTrv9xMOT4LoX
	 dyizVL0qca1O7AmqbrmWfmGB/qi4mMv6rt5ztdN286H64vCnEL4qGSdiJQHgEiSvu9A5P
	 9xmFUHXY2rvB1xswmTKuceLkO9ng75A/NsvTSl5kbJ45xQiFienxm8nI1HMD0WfPN4Gdc
	 DOCZUDejI0aXZKIElQoGCQZmh3soWUJDVcn6gKtZKPcuZMo3RUut0AxiogjaXoFhTAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CI8gkwbj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A630606A329;
	Sun, 13 Dec 2026 01:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CI8gkwbj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4101F00936;
	Sun, 13 Dec 2026 01:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124048;
	bh=Yzjk4q4u/Um/heInOIcBj7T5sxPItjW6GC8E14N19yA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CI8gkwbjCO0YWo12vg3hOSkQ/YPVu9BgXTjTWyFk6kZCy6EZo7kl3axdrkNvWgbVV
	 8b6Lfs2W9HcpcCkqoufzbG6SMAWjXEvCtQYOIWJfm1TrVcV+l7syB57mHXRUU7rWGP
	 nm+hwTvuPl/LrRTBvcRIBBhf7SipY1/BiC5OTonFRJ6Zs7kBzTAxjALIzES2/+KhA/
	 vrTnRWM7Wb/KTDbcW1CpGTHNfVQ9li23m3cK68XNI+j2E6+/ijBWMPAcgZ+9hd8+WM
	 16SYUHLsxU6TnjEv6+WCLH9KTt6A1Jpjp1Tm8y9a/6p/bu2aTn8KccTWzFX48eoX1y
	 XBjnfRSTjqDoQ==
Subject: Re: [PATCH net v5 2/4] net: mscc: ocelot: fix the offload count of a
 bridged LAG
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: jiri@resnulli.us, vladimir.oltean@nxp.com, razor@blackwall.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, alexandre.belloni@bootlin.com,
 bridge@lists.linux.dev, netdev@vger.kernel.org, koral.ilgun@adtran.com
Date: Sun, 13 Dec 2026 01:07:26 +0000
Message-ID: <179712404664.3136.4680133366098754123@kernel.org>
In-Reply-To: <20261212010142.3570196-3-koralilgun@gmail.com>
References: <20261212010142.3570196-3-koralilgun@gmail.com>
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

Critical: 0 · High: 1 (2) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] When a bridged ocelot LAG leaves the bridge, the LAG is never
  unoffloaded, so offload_count is never dropped and the hwdom bit leaks.
- [Medium] The new gate in ocelot_netdevice_pre_lag_leave(), `if
  (priv->port.bridge != bridge_dev) return;`, relies on…
- [Low] net: ocelot: type-confused read in
  ocelot_netdevice_pre_lag_leave()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ocelot_bridge_num_put() (drivers/net/ethernet/mscc/ocelot_net.c:1376)…
- [High] This problem wasn't introduced by this patch, but the early loop
  exit it keeps in ocelot_netdevice_lag_changeupper()…

--

net: mscc: ocelot: fix the offload count of a bridged LAG

ocelot_netdevice_changeupper() already returns a notifier value. This patch
stops ocelot_netdevice_lag_changeupper() from passing that value through
notifier_from_errno() a second time, so bridge join errors now reach
__netdev_upper_dev_link(). It also makes ocelot_netdevice_pre_lag_leave()
unoffload the LAG only for a port whose ocelot_port->bridge matches the
LAG's bridge.

> diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
> index 4d45e136f08f5..35fe6c2e82741 100644
> --- a/drivers/net/ethernet/mscc/ocelot_net.c
> +++ b/drivers/net/ethernet/mscc/ocelot_net.c
> @@ -1485,12 +1485,17 @@ static int ocelot_netdevice_lag_join(struct net_device *dev,
>  static void ocelot_netdevice_pre_lag_leave(struct net_device *dev,
>  					   struct net_device *bond)
>  {
> +	struct ocelot_port_private *priv = netdev_priv(dev);
>  	struct net_device *bridge_dev;
>
>  	bridge_dev = netdev_master_upper_dev_get(bond);
>  	if (!bridge_dev || !netif_is_bridge_master(bridge_dev))
>  		return;
>
> +	/* Only the ports that joined the bridge offload the LAG */
> +	if (priv->port.bridge != bridge_dev)
> +		return;

[Severity: Low]
Is dev always an ocelot port here?

When a LAG of ocelot ports leaves an outer LAG that is a bridge port,
ocelot_netdevice_lag_prechangeupper() calls
ocelot_netdevice_prechangeupper(dev, lower, info) with dev set to the
inner LAG. This netdev_priv(dev) is then a struct bonding or a struct
team, not a struct ocelot_port_private, and priv->port.bridge reads
whatever sits at that offset in the other driver's private data.

The commit message says the read is in bounds and never matches the
bridge. On current layouts it lands on bonding::primary_slave or on a
field of struct team, and none of those can equal bridge_dev. That
still makes the control flow here depend on the private layout of
the bonding and team drivers, and nothing in ocelot enforces it.

Before this patch, netdev_priv(dev) was only passed as an opaque ctx
to switchdev_bridge_port_unoffload(), so this is the first place that
actually dereferences it as an ocelot port.

Would it be better to return early when ocelot_netdevice_dev_check(dev)
fails, before reading priv? Or should the argument order in
ocelot_netdevice_lag_prechangeupper() be fixed so that dev is always
an ocelot port here? Either way, skipping the unoffload of the outer
LAG would be explicit instead of a side effect of struct bonding and
struct team happening to keep a non-matching pointer at that offset.

[Severity: Medium]
Can ocelot_port->bridge still be stale here after a plain sequence of
commands, so that the unoffloads still don't match the joins?

ocelot_netdevice_lag_changeupper() still returns after the first lower on
NOTIFY_OK. So when the LAG leaves the bridge, only the first port runs
ocelot_netdevice_bridge_leave(). Tracing this sequence:

1. swp0 master bond0; bond0 master br0
   Only swp0 runs ocelot_netdevice_bridge_join(), offload_count = 1.

2. swp1 master bond0
   ocelot_netdevice_lag_join() joins swp1 to the bridge, offload_count = 2,
   swp1->bridge = br0.

3. bond0 nomaster
   The PRECHANGEUPPER unoffload is lost (see the comment on
   ocelot_netdevice_lag_prechangeupper() below). On CHANGEUPPER only swp0
   runs the bridge leave, so swp1->bridge stays br0 and swp1 keeps its
   hardware bridge state.

4. bond0 master br0
   Only swp0 joins, and the new bridge port has offload_count = 1.

5. swp1 nomaster
   The new test passes because swp1->bridge == br0.
   switchdev_bridge_port_unoffload(bond0, priv1) drops offload_count to 0
   and releases the hwdom while swp0 still forwards in hardware and marks
   frames with offload_fwd_mark.

6. swp0 nomaster
   The test passes again, and nbp_switchdev_del() hits:

	if (WARN_ON(!p->offload_count))

There is a second way to get a stale pointer. If ocelot_add_vlan_unaware_pvid()
fails in ocelot_port_bridge_join() after ocelot_port->bridge = bridge, the
pointer stays set, because the err_join path in
ocelot_netdevice_bridge_join() does not clear it.

The commit message notes that stale pointers are not covered. This sequence
needs no error path, though. Does the stated goal "so that the unoffloads
match the joins" hold for a bridged LAG?

Step 5 also interacts with the series patch that clears the hwdom of a port
that stops the offload. The bridge would then refuse frames toward ports
without a hwdom and send copies to the other ocelot ports.

[Severity: High]
This isn't a bug introduced by this patch, but the new test only gates the
unoffload. ocelot_netdevice_lag_leave() still calls
ocelot_netdevice_bridge_leave() for a LAG member that never joined the
bridge, and that call ends in ocelot_bridge_num_put():

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_bridge_num_put() {
	...
	if (!ocelot_bridge_num_find(ocelot, bridge_dev))
		clear_bit(bridge_num, &ocelot->bridges);
}

Is this test inverted? ocelot_bridge_num_find() returns the bridge_num of a
port still on the bridge, or -1 if there is none.

When the last port leaves, !(-1) is false and the bit leaks. The bit is
cleared only when another port still on the bridge holds bridge_num 0.

After num_phys_ports bridge lifetimes, find_first_zero_bit() returns
num_phys_ports for every new bridge. Coexisting VLAN-unaware bridges would
then share a bridge_num and the same reserved PVID.

Can this also reach clear_bit(-1, &ocelot->bridges)?
ocelot_port_bridge_leave() sets bridge_num = -1, and a member that never
joined passes its own bridge_num:

1. swp0,swp1 master bond0; bond0 master br0
   swp0 gets bridge_num 0.

2. swp1 nomaster
   clear_bit(0) runs too early, and swp1->bridge_num becomes -1.

3. bond0 nomaster; swp1 master bond0; bond0 master br0
   swp0 gets bridge_num 0 again.

4. swp1 nomaster
   ocelot_bridge_num_put(ocelot, br0, -1) runs. ocelot_bridge_num_find()
   returns 0, so clear_bit(-1, &ocelot->bridges) runs outside the bitmap
   word.

> +
>  	ocelot_netdevice_pre_bridge_leave(dev, bond);
>  }
>
> @@ -1564,7 +1569,7 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
>
>  		err = ocelot_netdevice_changeupper(lower, dev, info);
>  		if (err)
> -			return notifier_from_errno(err);
> +			return err;

[Severity: High]
Now that -EBUSY propagates, does the LAG bridge join start to fail outright
after repeated leave/rejoin cycles?

When a bridged LAG leaves its bridge (ip link set bond0 nomaster), the
unoffload goes through ocelot_netdevice_lag_prechangeupper():

	err = ocelot_netdevice_prechangeupper(dev, lower, info);

Here dev is the LAG and lower is the physical port. That is the reverse of
the order used by the join path above:

	err = ocelot_netdevice_changeupper(lower, dev, info);

ocelot_netdevice_pre_bridge_leave(bond0, swpX) therefore calls
switchdev_bridge_port_unoffload(swpX, netdev_priv(bond0), ...). In
br_switchdev_blocking_event(), a bond slave has no bridge port, so the
SWITCHDEV_BRPORT_UNOFFLOADED event is dropped:

	p = br_port_get_rtnl(dev);
	if (!p)
		goto out;

The CHANGEUPPER path, ocelot_netdevice_bridge_leave(), never unoffloads.
del_nbp() only calls switchdev_deferred_process().

So none of these run for the LAG's bridge port:

  br_switchdev_port_unoffload()
  nbp_switchdev_unsync_objs()
  nbp_switchdev_del()
  nbp_switchdev_hwdom_put()

As a result, its bit in br->busy_hwdoms stays set after the port is freed.

If the LAG is the only port of that switch in the bridge, each leave/rejoin
cycle takes a new bit in nbp_switchdev_hwdom_set():

	hwdom = find_next_zero_bit(&br->busy_hwdoms, BR_HWDOM_MAX, 1);
	if (hwdom >= BR_HWDOM_MAX)
		return -EBUSY;

After BR_HWDOM_MAX - 1 cycles, every new switchdev offload on that bridge
fails with -EBUSY. With this change, ip link set bond0 master br0 then fails
instead of having the error swallowed.

The swapped arguments come from 2f5dc00f7a3e, which is in the Fixes tags.
The commit message mentions the swap only for the outer LAG case.

Should ocelot_netdevice_lag_prechangeupper() call
ocelot_netdevice_prechangeupper(lower, dev, info) instead, so that the
bridged LAG's unoffloads match its joins?

[Severity: High]
This is a pre-existing issue, but the early return kept here on NOTIFY_OK
can cause a hardware forwarding blackhole.

Take a LAG that already has several ocelot members (swp0 and swp1) when it
joins a bridge with ip link set bond0 master br0. Only swp0 runs
ocelot_port_bridge_join(). swp1 keeps ocelot_port->bridge == NULL but stays
in the LAG's bond_mask.

For another bridged ocelot port A:

- ocelot_get_bridge_fwd_mask() only includes ports with
  ocelot_port->bridge == bridge. PGID_SRC + A therefore has swp0 but not
  swp1.

- ocelot_set_aggr_pgids() writes the full bond_mask as the LAG destination.
  It also spreads the aggregation codes over all active members, including
  swp1:

	if (num_active_ports)
		ac |= BIT(aggr_idx[i % num_active_ports]);

The analyzer ANDs these masks. Take a frame from A toward the LAG whose
aggregation code selects swp1. Won't it end up with an empty port set and
be dropped?

A CPU copy would carry offload_fwd_mark because A is bridged, so the
software bridge would not forward it to the LAG either.

The commit message says that only the first port joins and leaves the full
loop to a later series. This behavior dates back to 41e66fa28fef.

>  	}
>
>  	return NOTIFY_DONE;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212010142.3570196-1-koralilgun%40gmail.com
