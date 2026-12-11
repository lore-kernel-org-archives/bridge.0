Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987874;
	b=zs8ysBHWmiQh+ZRwifAWEqxGc8d9RuQ5LLLnTqiTA7qUBoqnHldtM5lfOHbd5m+YIjSm
	 ohRVJKM2ab5bGNjNtYs7SIKZejP1aw5knpph5rPhWNru9tHYqT9EHYJ98pkjCSuRFjLOO
	 C2rbE1f+KsnDMawZo0AdiIgUkkWHdFjvaaxyuM734Y/6yikpQjCwNYMWFvEabtvWRQ1qO
	 mcDyFRA22QXQ4DufJFTfrumk+TlxfbSloZ7nMy1UOrVY8AjDExLsAzzwlbjRuV0ki4nmA
	 j5o/ddhV76hs2oLUBUI9fRRn+AGCfV3oHEaKyiOCWg1KGLC7vwx108kvRqskTEW2PrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987874;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vGKbd6Pzxjn/mioMg4wqbkDs5Hzekjg94MjJfZJ1HVA=;
	b=JYI6gNOuGhbJCPthG6LIQCIB1uBfR03/EusN4szQFE2LaMAM1tKr0gZwwK01qosvsejK
	 JF4I65ysPz8OB1d8XUPbrpzj4SBcv+QdQZ+zaQ0X7gMvExfbEh+aW+oktn5/IpUdjPltS
	 BW+aXB5bGoWmeTn6Ygu0teldVb8zYQ98k49xHdpM6ISRBCE4q42koWiD8bafB2ysDUk7n
	 Jurm3Hshk2q6oe39GkXJi9LYO1RAoBO+iU6ElX/pSBmTTU4LxqoOCy1PaoNLUpcxNJIKp
	 m9ntGOo2WYnf9hkkDQWVZlu6ZbNT3BVzwoLl3Zmx/Y9s7ywkPGMDlSwmZz6sy3WgNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgL7lQh7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C57606A327;
	Fri, 11 Dec 2026 11:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgL7lQh7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECF8E1F0092B;
	Fri, 11 Dec 2026 11:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987874;
	bh=vGKbd6Pzxjn/mioMg4wqbkDs5Hzekjg94MjJfZJ1HVA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FgL7lQh7Axo8XOIbxxGAZEfRDo7TjyVMgvq6erZ88Cf96GVicuiGUGPbK0lhWiUGL
	 DVrz3kCOMY87OUKE1nh/u7ivkLTuZiLMhxJMBAGoKTEGZkpmLE2XxxIEd0IiO3MkuY
	 9hTDENMVCbXgHiQXQdlXohPByDY9RN45TGcAbd78RPJfjKJLRuLprhilfLef1IFmlC
	 26ZAIMf2R6A4VnKplNx4NVj1K6NFOgx8oj8zNEQZwhcsjeNoS+058jF1tjze4F1PuK
	 PSl0h2uzkqTPA1ng4VdJ+2ex3NVvef8LkbrHJowIlJMpim55sERQBxAscjagArPsiy
	 jo4CcRwDHxPlQ==
Subject: Re: [PATCH net-next 2/4] net: bridge: switchdev: replay the whole MDB
 of a port
From: netdev-bot+sashiko@kernel.org
To: admin@wizle.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, razor@blackwall.org,
 idosch@nvidia.com, andrew@lunn.ch, olteanv@gmail.com, willemb@google.com,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 jensemil.schulzostergaard@microchip.com, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org
Date: Fri, 11 Dec 2026 11:17:52 +0000
Message-ID: <179698787250.3148.1576661175561181854@kernel.org>
In-Reply-To: <20261208-mdb-pair-v1-2-eb19e70f21de@wizle.tech>
References: <20261208-mdb-pair-v1-2-eb19e70f21de@wizle.tech>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Replaying the MDB while snooping is disabled now writes
  multicast forwarding entries into switch hardware at a point where the…
- [Medium] The deletion replay is still dropped completely when a
  queueing allocation fails.
- [Low] The commit fixes a user-visible bug but has no Fixes: tag.

--

net: bridge: switchdev: replay the whole MDB of a port

This commit removes the early return in br_switchdev_mdb_replay() that
skipped the MDB replay while multicast snooping is disabled. It also
makes the deletion replay continue past notifier failures instead of
stopping at the first one.

> Replay the MDB also with snooping disabled. There is nothing to roll
> back on a deletion, so go on past the ones that fail.
>
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>

[Severity: Low]
Should this have a Fixes: tag?

The commit message describes user-visible effects:

- a port that joins with snooping disabled misses additions
- a port that leaves keeps entries its driver was given

The check being removed was moved into br_switchdev.c by commit
9776457c784f ("net: bridge: mdb: move all switchdev logic to
br_switchdev.c"). It was carried over from the original replay helper in
br_mdb.c.

Without the tag, stable maintainers can't tell which kernels this applies
to. The other fixes in the series that depend on it are missing the same
information.

> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 908f11c98a36b..b9f653173a023 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c
> @@ -715,9 +715,6 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>  
>  	br = netdev_priv(br_dev);
>  
> -	if (!br_opt_get(br, BROPT_MULTICAST_ENABLED))
> -		return 0;
> -

[Severity: Medium]
Without this check, a port that starts offloading while snooping is off
gets SWITCHDEV_PORT_OBJ_ADD for every host-joined group and for every
port group of its bridge port. Can that put multicast forwarding entries
into hardware while the bridge expects flooding?

With snooping off, the software datapath ignores the MDB:

net/bridge/br_multicast.c:br_mdb_entry_skb_get() {
    ...
	if (!br_opt_get(br, BROPT_MULTICAST_ENABLED) ||
	    br_multicast_ctx_vlan_global_disabled(brmctx))
		return NULL;
    ...
}

Documentation/networking/switchdev.rst also says "when IGMP snooping is
turned off, multicast traffic must be flooded to all ports within the
same bridge that have mcast_flood=true".

On lan966x, lan966x_port_mc_set(port, false) clears all hardware MDB
entries when MC_DISABLED arrives. However, lan966x_mdb_ip_add() and
lan966x_mdb_l2_add() never check port->mcast_ena, and they always write
the shared MAC table.

For a direct br_add_if(), the deferred MC_DISABLED queued by
br_multicast_add_port() runs after the replay and clears the entries
again. When a lan966x port joins a LAG that is already a bridge port, no
MC_DISABLED follows:

lan966x_lag_port_join()
  switchdev_bridge_port_offload()
    br_switchdev_port_offload()
      nbp_switchdev_sync_objs()
        br_switchdev_mdb_replay(adding=true)
          lan966x_handle_port_mdb_add()
            lan966x_mdb_ip_add()
              lan966x_mac_ip_learn()

Wouldn't the switch then forward the affected group/VID only to
mdb_entry->ports (plus a CPU copy) instead of flooding it? Listeners on
other lan966x ports would lose that group's traffic.

DSA drivers have no handler for SWITCHDEV_ATTR_ID_BRIDGE_MC_DISABLED.
When DSA ports join after snooping was disabled, the replayed HOST_MDB
and PORT_MDB objects become static multicast entries, for example on the
CPU port. That limits forwarding where the hardware used to flood.

The bridge already leaves host-joined and permanent entries in switchdev
for ports that were offloading when snooping was turned off. This change
also applies that state to ports that join later.

>  	if (adding)
>  		action = SWITCHDEV_PORT_OBJ_ADD;
>  	else
> @@ -767,7 +764,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>  		err = br_switchdev_mdb_replay_one(nb, dev,
>  						  SWITCHDEV_OBJ_PORT_MDB(obj),
>  						  action, ctx, extack);
> -		if (err == -EOPNOTSUPP)
> +		/* A deletion has nothing to roll back, so go on with the others */
> +		if (err == -EOPNOTSUPP || !adding)
>  			err = 0;
>  		if (err)
>  			goto out_free_mdb;

[Severity: Medium]
This lets the delivery loop continue past failed deletions. Can the
deletion replay still be dropped completely before the delivery loop
runs?

br->mdb_list is scanned under multicast_lock, and during the scan
br_switchdev_mdb_queue_one() allocates with GFP_ATOMIC:

	pmdb = kmemdup(&mdb, sizeof(mdb), GFP_ATOMIC);
	if (!pmdb)
		return -ENOMEM;

Both callers in the scan, for host-joined entries and for port groups,
jump to out_free_mdb on failure:

			err = br_switchdev_mdb_queue_one(&mdb_list, dev, action,
							 SWITCHDEV_OBJ_ID_PORT_MDB,
							 mp, dev);
			if (err) {
				spin_unlock_bh(&br->multicast_lock);
				goto out_free_mdb;
			}

out_free_mdb frees every object queued so far without delivering any of
them, so the new !adding check is never reached.
nbp_switchdev_unsync_objs() ignores the return value:

	br_switchdev_mdb_replay(br_dev, dev, ctx, false, blocking_nb, NULL);

The port is then unoffloaded without any SWITCHDEV_PORT_OBJ_DEL being
sent. Its driver keeps every MDB entry it had, including the DSA
refcounts on CPU and user ports. Isn't that the same stale state the
commit message sets out to remove?

The later patch in the series ("net: dsa: count the MDB entries of user
ports") relies on additions and deletions pairing up through these
replays.

For deletions, could the objects that were already queued still be
delivered, or the allocation be moved outside the spinlock?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-mdb-pair-v1-0-eb19e70f21de%40wizle.tech
