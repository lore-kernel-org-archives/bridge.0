Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952998;
	b=dI3FHExVk14vW4hQqTLzNOS8IjpkocaVtfdxW/hENa2CTzZOoVs6/6iA6zBZjViA+6YN
	 GqT3JX7Cyj9jGYa8UKVwGZ+Bm0rukSYU4wOubgEE/RdXCBQON34LRQUxKLK7lXuYC5+nn
	 HE5CWV5tRFg62ngykDdy6dm/+L5ULfngmE9N8XiZPgFV5IyQfo4UPe7KjW0CCVLI4vAuN
	 YVhoz+MawiZYvM0qJO5qZwm0LC8mHYtYmvEvK+pqwHAwQQVYCKJEKwDvBwxVTWlxStBtR
	 Cxy8qYv+0HzjovU3LgYJuTrUWUh1SEgDsca1hAVX68af+2Ow9HabVIfqm1UUGkq0+cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952998;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HjKU6wPX4BPgLgQfX3UTVQacKmGXwNPU6BUUy/HC4lo=;
	b=QPvZxs6UIpumzhD5EWCQfPCJmSvXuBtjytZSsHb9I5mBlZZjOPqXXZNwlJH8E3PtwTk+
	 3i5W1ZwJv2OjTUH37Aja9BYVniv9kI8IWG9U5gFfzTF2Kpf9bbEXwHwJs2mCHQYQQTOxg
	 S0riUR4F8RUqV1FK91hNzOgZTeZh22J4/PTCwHmGRrWyhDeWpPuF9UjNg9ne3zKVh4FCR
	 U5ztlBZmMwVQlmBAI6rkC/LwObJ2Q/5INIGk/Q7jLs8dOd6BWtDMUgdMJ4P5y+Anf4kdv
	 RH0rAHrOooT5xhAhdL146rOubdom+MJLRWgepfYUbcSkh7hbjeG5UJW+iYEFVkV1xbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URY+GJTB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65A8606A327;
	Fri, 11 Dec 2026 01:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URY+GJTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6717A1F0092B;
	Fri, 11 Dec 2026 01:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796952998;
	bh=HjKU6wPX4BPgLgQfX3UTVQacKmGXwNPU6BUUy/HC4lo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=URY+GJTB2tb5EpHekKk4MFOxG9s6PJmwcfV/OdhrhGznOsbORc6FKkRxCmLGjHRCF
	 kcXbIxNKRo0+nMtr0j7H2Ilo2lEAl9oxRrCWD2g9Xm8s+2bByoIA6cd4sHXJzsFtua
	 H22RcIlVyT4e31TbvSRkA9ALTJ6IRQdkbXuqTIsxQFWahKerEW3ttQHb4aYawh5zPL
	 TnmHFBDPQM+cPHyTdpJQQBqCqampMQtcZa+Hu2XemYyHPLad9EqCFTg3fPjRJMJfQJ
	 62Qjb5xbnkWai/HhVHLXXHZVn12jPi1yUg2qrynEzaEv7VQqOKWsTiYRcoc5MbGanJ
	 bC0aDjfrPKYJg==
Subject: Re: [PATCH net v4 4/4] net: bridge: switchdev: clear the hwdom of a
 port that stops the offload
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: jiri@resnulli.us, vladimir.oltean@nxp.com, razor@blackwall.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, alexandre.belloni@bootlin.com,
 bridge@lists.linux.dev, netdev@vger.kernel.org, koral.ilgun@adtran.com
Date: Fri, 11 Dec 2026 01:36:36 +0000
Message-ID: <179695299693.3148.17639003811288701136@kernel.org>
In-Reply-To: <20261210010815.1596371-5-koralilgun@gmail.com>
References: <20261210010815.1596371-5-koralilgun@gmail.com>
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

- [Medium] The patch creates a window in which the bridge and DSA
  disagree on whether a port is offloaded, and frames are misforwarded…
- [Low] The commit message does not list every driver that gets the new
  hwdom-0 window.

--

net: bridge: switchdev: clear the hwdom of a port that stops the offload

This patch clears the hwdom of a bridge port when its last switchdev
offload stops, so the hwdom is released even if the port stays in the
bridge. nbp_switchdev_hwdom_set() now skips ports without a hwdom, and the
forwarding helpers read the hwdom once with READ_ONCE(). It also replaces
nbp_switchdev_can_offload_tx_fwd() with nbp_switchdev_tx_fwd_hwdom().

> ocelot has the same LAG leave
> window, from ocelot_netdevice_pre_lag_leave() to
> ocelot_netdevice_lag_leave(). The window lasts for one RTNL operation.

[Severity: Low]
Earlier, the commit message lists dpaa2-switch with DSA and ocelot as a
driver that unoffloads a LAG bridge port while the LAG stays in the bridge.
The LAG leave window paragraph names only DSA and ocelot. Does dpaa2-switch
have the same window?

dpaa2_switch_port_prechangeupper() unoffloads the port when it is unlinked
from a LAG:

	} else if (netif_is_lag_master(upper_dev)) {
		if (!info->linking) {
			if (netif_is_bridge_port(upper_dev))
				dpaa2_switch_port_pre_bridge_leave(netdev);
			return 0;
		}

The hardware is reconfigured only later, from the NETDEV_CHANGEUPPER
handler, through dpaa2_switch_port_bond_leave()->dpaa2_switch_set_lag_cfg()
and dpaa2_switch_port_bridge_leave().

Between those two points the LAG has hwdom 0. The switch still forwards
between the trunk and its other bridged ports. dpaa2 RX still sets
skb->offload_fwd_mark from port_priv->fdb->bridge_dev.

In __bond_release_one(), bond_update_slave_arr() runs only after
bond_upper_dev_unlink(). So a frame that the hardware already forwarded
could also go out through the LAG.

Should the message list dpaa2-switch as well, with a window from
dpaa2_switch_port_prechangeupper() to dpaa2_switch_port_bond_leave()?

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
This clears the hwdom at unoffload time. Is there now a window where DSA
still marks frames from the port, but the bridge has no hwdom for it?

dsa_port_change_conduit() does:

	if (bridge_dev) {
		dsa_port_pre_bridge_leave(dp, bridge_dev);
		dsa_port_bridge_leave(dp, bridge_dev);
	}

dsa_port_pre_bridge_leave() calls switchdev_bridge_port_unoffload(), which
reaches nbp_switchdev_del() and clears the hwdom. It then runs
dsa_flush_workqueue(). dp->bridge is cleared only later, in
dsa_port_bridge_leave()->dsa_port_bridge_destroy().

During that time, taggers that use dsa_default_offload_fwd_mark() still do:

	skb->offload_fwd_mark = !!(dp->bridge);

A frame received in the window has offload_fwd_mark set.
nbp_switchdev_frame_mark() reads hwdom 0 and leaves src_hwdom at 0. Then
nbp_switchdev_allowed_egress() evaluates:

	return !test_bit(hwdom, &cb->fwd_hwdoms) &&
		(!skb->offload_fwd_mark || cb->src_hwdom != hwdom);

The result is false for every bridge port with hwdom 0, such as veth or tap
ports. It is true for the other ports of the same switch, which the hardware
has already forwarded the frame to.

Does this drop the frame toward software-only bridge ports and send a
duplicate to the other switch ports?

The rejoin through dsa_port_bridge_join() looks like it has the same issue
in the other direction. dp->bridge is set there before
switchdev_bridge_port_offload() assigns a hwdom.

Before this patch, the stale hwdom stayed set during these windows, so
software forwarding still matched the hardware.

The commit message describes this window and accepts it as a trade-off.
Is the temporary misforwarding acceptable here? Or could the hwdom stay set
until the driver stops marking frames from the port?

>  
>  	if (test_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags)) {
>  		clear_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210010815.1596371-1-koralilgun%40gmail.com
