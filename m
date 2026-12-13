Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124046;
	b=kfvoVlHXOEWE44vwppGRU8ua/BwllWT2JRSupS2zATmOPd+6L7v7oNeKp3t7j+2JqKEG
	 GmToQhs3tEfjKsHW33QpyulH59u1To+zyOP+h0Ae8XFP1zEJHBP8KaHtASEAd7IxyuVB4
	 VySaiQfXsXJm7B+3Fgf9gsD2t4OH8ZhIqhLllQqdZ00aTEmvSnZSYzPNd647uHwy7FU0Q
	 6eTO15VDWR7Atn90q4TEL6i2wT/hxUVmnbV2Z+wUjzDd2BENq9Yl26d7AUIhPooWCM0/r
	 NUZPgKbD7xrNXcYAEKVS8yOcXdFFzd6eakoYZS3B/paGAWxVvA7CoSi0l404TT4VCiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124046;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jmUq4/j/haEws0xu8VW52ve2m5eETS/Sxo/iCoEB0k8=;
	b=KNXvOUzq/sR2U+6RmROtWp4OOGC9xHTH6Lmp7zdEhINxqLKIQHjopL8FtDStlJPvUq80
	 zez969hixFtU059wtzvVJkNAZmO/1qbvAmIdhB2ozfmEt8DM961uhTBMAGhkqnyV8sgTu
	 IIAZhDlJ8gzicjmlDBavbxzRJEajnNKzbtrvOTnoYfSWAeuFPRVh5K6KODns0Vg21VYYG
	 PGmRjHBlzRqwoG89t8tWFpWExeRofug4vzNRHKn6e21XwzxRGZgoW2nnINnPI20hDtgk5
	 pH9zT+v53SwNTPk5QFiBepPMgNzy9lpmgdyQ1rYdzhzjDOcgWOdZLDbGvETA7BQqhkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWiDRviG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68FC606A31A;
	Sun, 13 Dec 2026 01:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWiDRviG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 578CF1F00936;
	Sun, 13 Dec 2026 01:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124046;
	bh=jmUq4/j/haEws0xu8VW52ve2m5eETS/Sxo/iCoEB0k8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IWiDRviG9HKUMb8b6uy7ALKROG2JZq174hQwsKZ6dz9SbGFL61jUoCGBrsf7802zU
	 +RHvxWX6pPvXsDBxTteOFYWudPOhbfxA2FPpggu8B+/IQWGj041W3ihjkxfZBoOtEz
	 hYG7hl3M/btBQZNRv59HwtH4C1rZ4hu6Zvx1ysl30T1thiExhgXTWQaGIcF9UIT81Q
	 mGPiNPMw56ZcwqO/rvH/LMgXcoa3/0Gir9fFHtPkqf9Dky4CTlaAQ7OvlRNG0uNxUO
	 wjzT6KgDnFsR0+tEU8LogMDr9TrR7GU1M013fXxsC4jXqBKFcnSVRqlF6XyBJHRULy
	 SjOin7bVlW6Ww==
Subject:
 Re: [PATCH net v5 1/4] rocker: fail the bridge join when the offload fails
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: jiri@resnulli.us, vladimir.oltean@nxp.com, razor@blackwall.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, alexandre.belloni@bootlin.com,
 bridge@lists.linux.dev, netdev@vger.kernel.org, koral.ilgun@adtran.com
Date: Sun, 13 Dec 2026 01:07:24 +0000
Message-ID: <179712404483.3136.3017615111096687924@kernel.org>
In-Reply-To: <20261212010142.3570196-2-koralilgun@gmail.com>
References: <20261212010142.3570196-2-koralilgun@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] rocker: missing bridged check in
  ofdpa_port_attr_bridge_ageing_time_set()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it sits in the
  join/leave symmetry this patch works on.

--

rocker: fail the bridge join when the offload fails

This patch undoes the bridge join state in ofdpa_port_bridge_join() when
ofdpa_port_vlan_add() or switchdev_bridge_port_offload() fails. It also
returns the error from rocker_netdevice_event() with notifier_from_errno()
so that br_add_if() fails. It also makes ofdpa_port_attr_stp_state_set()
ignore STP states for a port that is not bridged.

> diff --git a/drivers/net/ethernet/rocker/rocker_ofdpa.c b/drivers/net/ethernet/rocker/rocker_ofdpa.c
> index 1e0558bd78c3b..4d59ad76dd175 100644
> --- a/drivers/net/ethernet/rocker/rocker_ofdpa.c
> +++ b/drivers/net/ethernet/rocker/rocker_ofdpa.c
> @@ -2471,6 +2471,9 @@ static int ofdpa_port_attr_stp_state_set(struct rocker_port *rocker_port,
>  {
>  	struct ofdpa_port *ofdpa_port = rocker_port->wpriv;
>  
> +	if (!ofdpa_port_is_bridged(ofdpa_port))
> +		return 0;
> +
>  	return ofdpa_port_stp_update(ofdpa_port, 0, state);
>  }

[Severity: Medium]
The commit message explains why ofdpa_port_attr_bridge_ageing_time_set()
is left alone. Does that argument still hold for a join that is
rejected?

br_init_port() queues SWITCHDEV_ATTR_ID_BRIDGE_AGEING_TIME with
SWITCHDEV_F_DEFER from new_nbp(), next to the two STP states. With this
patch, rocker_netdevice_event() vetoes the link. br_add_if() then takes
its error path without calling switchdev_deferred_process(). So the
ageing time reaches rocker after ofdpa_port_bridge_join() has cleared
bridge_dev, in the same way as the STP states.

ofdpa_port_attr_bridge_ageing_time_set() has no ofdpa_port_is_bridged()
check. For the standalone port it does three things:

- it overwrites ofdpa_port->ageing_time with the ageing time of a
  bridge that the port never joined
- it lowers the switch-wide ofdpa->ageing_time when that value is
  smaller
- it arms ofdpa->fdb_cleanup_timer at once

Nothing in rocker raises ofdpa->ageing_time again.
ofdpa_fdb_cleanup() reschedules itself at jiffies + ofdpa->ageing_time
for the whole switch. So a refused join to a bridge with a short ageing
time shortens the FDB ageing of every port on the switch for good. That
includes standalone ports, which still learn through
ofdpa_port_ev_mac_vlan_seen().

The changelog covers a join and a leave that both succeed. In that case
the port really was a member of the bridge. Here the join was refused,
so that bridge should leave nothing behind in rocker.

Would the same guard as in ofdpa_port_attr_stp_state_set() work in
ofdpa_port_attr_bridge_ageing_time_set()? On a successful join,
bridge_dev is set before rtnl_lock is dropped. On a leave, del_nbp()
runs switchdev_deferred_process() before the unlink. So the check
should not skip the attribute for a port that is really in the bridge.
DSA also skips this attribute when dsa_port_offloads_bridge_port() is
false.

[Severity: High]
This is a pre-existing issue, not one introduced by this patch, but it
sits in the join/leave symmetry this patch works on. The new check reads
ofdpa_port->bridge_dev through ofdpa_port_is_bridged(), and
ofdpa_port_bridge_leave() can leave that pointer stale.

If the first ofdpa_port_vlan_del() in ofdpa_port_bridge_leave() fails, the
function returns before it puts the internal VLAN and before it clears
bridge_dev:

drivers/net/ethernet/rocker/rocker_ofdpa.c:ofdpa_port_bridge_leave() {
	...
	err = ofdpa_port_vlan_del(ofdpa_port, OFDPA_UNTAGGED_VID, 0);
	if (err)
		return err;

	ofdpa_port_internal_vlan_id_put(ofdpa_port,
					ofdpa_port->bridge_dev->ifindex);
	...
	ofdpa_port->bridge_dev = NULL;
	...
}

ofdpa_port_vlan_del() can fail in ofdpa_port_router_mac() with
OFDPA_OP_FLAG_REMOVE, in one of two ways:

- the allocation in ofdpa_flow_tbl_term_mac() fails
- rocker_cmd_exec() returns an error in ofdpa_flow_tbl_del()

rocker_netdevice_event() only logs the unlink error, and the unlink
cannot be vetoed. So the port leaves the bridge, but rocker still treats
it as bridged. No dev_hold() is taken on the bridge_dev assignment.

Does this leak the reference on the bridge's internal VLAN ID?

Also, does the now standalone port never reach forwarding?
ofdpa_port_fwd_enable() still sees ofdpa_port_is_bridged() as true and
returns 0.

Once the bridge is deleted, can a later port bounce read freed memory?

  ip link del br1
  ip link set sw1p1 down
  ip link set sw1p1 up

ofdpa_port_open()
  ofdpa_port_fwd_enable()
    ofdpa_port_is_bridged()
      ofdpa_port_is_slave()
        strcmp(ofdpa_port->bridge_dev->rtnl_link_ops->kind, kind)

The new check in ofdpa_port_attr_stp_state_set() would read the same
stale pointer. No later patch in this series changes
drivers/net/ethernet/rocker/.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212010142.3570196-1-koralilgun%40gmail.com
