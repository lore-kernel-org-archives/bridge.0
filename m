Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952995;
	b=d2bTPVhKIb8vD+ile4Vw+C3gT2ESclOEUJU6l/KwFaDlf3j1kWqRRekBPXCfFPjj7YdU
	 8s8FQF6BO1uDCLS8K+KTDYZ/Q17/65QwGw0VJrgtR3iAcp320IwzQRZO0Hhy+loMM3/bC
	 3y7ojbCmjjbNfEnOYF3PXNwdbxzHyDbXupFDkurDv6Gp+nrgkwjN1GPxuU3BNBlf8DRsf
	 SIhG1I5MiM+4K2ZcKWpQTN6bqEF9hHnQtPBNeE6bgszG8JAo4GN6lEOq4I58SkfKxQzNr
	 Id6nUWFkNZNdmQMKbmdYkE98hEAwSnqDjrbpEAba5NYamG7KVYz8+9GIB57+USdmczA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952995;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Vw6Z0M8UV+lMMCXqGj5tdE1WgJf0H731jN/z5uXHL2Y=;
	b=D950TkiIBa7sogItmJ+tlq7UzMjHYeDEy/osaBK5w5sVMWj1YeX60lz4zVbZVFnea3hx
	 fwIZeSs+MTTGAKcIczhiTsLhbe5bKoGFMgkeCuZZnGcw1w9iXBVw07K1dHVxxQNstp2mH
	 TwMXJuacHiKd2NzKtBKQxV1hrAU+URtUs0I4DjzqxiSPuw/EVSqs2lFmrEL7fFd+A7ucj
	 SJtTmPevXwKCnVq5rGx7CW5WKp9ydx3bX8ESeOZLMRw1xTbDFa7d4D0yUBGnTtjoUpiht
	 WcJ3ddzv+WQCuXXUwBv26UdcXdp3gVqCJP4b5S1K3ShThPDZF6IicsRlpIsCDlxBb3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lK79lKOD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CC3606A31A;
	Fri, 11 Dec 2026 01:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lK79lKOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFE781F0093B;
	Fri, 11 Dec 2026 01:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796952995;
	bh=Vw6Z0M8UV+lMMCXqGj5tdE1WgJf0H731jN/z5uXHL2Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lK79lKODK3BrWBOHOTwuMOlHqlhvOkUlvGEn1eGLbYnKZteFVJWzAdiThdFUOhFcq
	 YOLFgpA2dbfoZa91aASU9useAzQ3g5eqgpzat9Phjxc7F70JaDkND6KEEzMHemV3ig
	 jPGyg2myO45vrGC0WQLEuPZd0j52CgIM+CSYN6uh/Z/NOzJuCK3xuRdVcYaDjBdChG
	 HpQRGK1M94/YTY+79T+yfnU7K1koiPM0/XspibeujxkbRfAaG7ZOsyMS702Cbcjo7G
	 5t4kV/02FgMiTW3CWGHugz9ijWgEnKYdEtz11bRTAtIGvm/ksb2sCJhusgBmzRjncJ
	 PbPO0/enYhMzA==
Subject:
 Re: [PATCH net v4 1/4] rocker: fail the bridge join when the offload fails
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: jiri@resnulli.us, vladimir.oltean@nxp.com, razor@blackwall.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, alexandre.belloni@bootlin.com,
 bridge@lists.linux.dev, netdev@vger.kernel.org, koral.ilgun@adtran.com
Date: Fri, 11 Dec 2026 01:36:33 +0000
Message-ID: <179695299353.3148.10132850497569049083@kernel.org>
In-Reply-To: <20261210010815.1596371-2-koralilgun@gmail.com>
References: <20261210010815.1596371-2-koralilgun@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] rocker: bridge join rollback drops and reallocates
  internal_vlan_id
- [Medium] rocker: failed bridge join mutates ageing_time via deferred
  switchdev

--

> diff --git a/drivers/net/ethernet/rocker/rocker_ofdpa.c b/drivers/net/ethernet/rocker/rocker_ofdpa.c
> --- a/drivers/net/ethernet/rocker/rocker_ofdpa.c
> +++ b/drivers/net/ethernet/rocker/rocker_ofdpa.c
> @@ -2583,10 +2586,25 @@ static int ofdpa_port_bridge_join(struct ofdpa_port *ofdpa_port,
>  
>  	err = ofdpa_port_vlan_add(ofdpa_port, OFDPA_UNTAGGED_VID, 0);
>  	if (err)
> -		return err;
> +		goto err_vlan_add;
> +
> +	err = switchdev_bridge_port_offload(dev, dev, NULL, NULL, NULL,
> +					    false, extack);
> +	if (err)
> +		goto err_bridge_port_offload;
> +
> +	return 0;
>  
> -	return switchdev_bridge_port_offload(dev, dev, NULL, NULL, NULL,
> -					     false, extack);
> +err_bridge_port_offload:
> +	ofdpa_port_vlan_del(ofdpa_port, OFDPA_UNTAGGED_VID, 0);
> +err_vlan_add:
> +	ofdpa_port_internal_vlan_id_put(ofdpa_port, bridge->ifindex);
> +	ofdpa_port->internal_vlan_id =
> +		ofdpa_port_internal_vlan_id_get(ofdpa_port,
> +						ofdpa_port->dev->ifindex);
> +	ofdpa_port->bridge_dev = NULL;
> +	ofdpa_port_vlan_add(ofdpa_port, OFDPA_UNTAGGED_VID, 0);
> +	return err;
>  }
>  
>  static int ofdpa_port_bridge_leave(struct ofdpa_port *ofdpa_port)

[Severity: Medium]
On this error path the port gives back the internal VLAN of the
bridge and then asks ofdpa_port_internal_vlan_id_get() for one for
dev->ifindex. The earlier ofdpa_port_internal_vlan_id_put() in this
function already dropped the entry of the port. So this is a fresh
allocation, and two things can go wrong.

First, ofdpa_port_internal_vlan_id_get() returns 0 when kzalloc_obj()
fails. That is not unlikely here if ofdpa_port_vlan_add() itself just
failed with -ENOMEM. The result goes into ofdpa_port->internal_vlan_id
unchecked, and the following ofdpa_port_vlan_add() then programs the
untagged VLAN on internal VLAN 0, which is not a valid internal VLAN.
dev->ifindex is also missing from internal_vlan_tbl after that, so the
next join logs that the ifindex is not found when it puts it.

Second, even when the allocation succeeds, the bitmap scan returns the
lowest free bit. The port can come back with a different
internal_vlan_id than it had before the join, for example on a
multi-port switch where other ports have already moved to a bridge
VLAN. Standalone IPv4 routes from ofdpa_port_fib_ipv4() and neighbour
L3_UNICAST groups from ofdpa_port_ipv4_neigh() were programmed with
the old internal_vlan_id. They keep pointing at the L2 interface group
of the old VLAN, which the first ofdpa_port_vlan_del() removed. L3
forwarding on the standalone port then breaks after a join that was
supposed to have been undone.

The changelog says the undo does not check the errors of its own calls
because it returns the join error anyway. Here, though, the undo
leaves the port in a state that differs from the one before the join,
not just unprogrammed.

Would it work to save the old internal_vlan_id and keep the reference
on the dev->ifindex entry until the join has succeeded? The rollback
could then restore the saved ID without any allocation.

[ ... ]

> @@ -2471,6 +2471,9 @@ static int ofdpa_port_attr_stp_state_set(struct rocker_port *rocker_port,
>  {
>  	struct ofdpa_port *ofdpa_port = rocker_port->wpriv;
>  
> +	if (!ofdpa_port_is_bridged(ofdpa_port))
> +		return 0;
> +
>  	return ofdpa_port_stp_update(ofdpa_port, 0, state);
>  }
>  

[Severity: Medium]
This check covers the deferred STP states that br_init_port() queues
before the link. br_init_port() also queues
SWITCHDEV_ATTR_ID_BRIDGE_AGEING_TIME with SWITCHDEV_F_DEFER through
__set_ageing_time(). After a failed join, that attribute still reaches
ofdpa_port_attr_bridge_ageing_time_set().

That handler does more than set the ageing time of the port, which is
all the changelog says it does:

- It lowers the switch-wide ofdpa->ageing_time when the port value is
  smaller, and nothing raises it again.
- It kicks ofdpa->fdb_cleanup_timer.

ofdpa_fdb_cleanup() then rearms with ofdpa->ageing_time for the whole
switch. So a rejected join to a bridge with a short ageing_time, or 0,
changes the FDB cleanup cadence of every port on the switch. This
happens because of a port that never joined the bridge.

Should ofdpa_port_attr_bridge_ageing_time_set() get the same
ofdpa_port_is_bridged() check? The deferred switchdev work takes rtnl,
so on a successful join it should only run after bridge_dev is set.
Please confirm that, though. Either way, the changelog sentence about
the deferred ageing time should describe what happens to
ofdpa->ageing_time.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210010815.1596371-1-koralilgun%40gmail.com
