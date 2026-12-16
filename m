Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409114;
	b=BVCXQGdKtP4+jCaqQCXrO+plW1TrzgzBEEpBdsbiUKvuW3kQ2A+V7k7/ZcM6t7KQWtLl
	 qLqxpB/Cv/vm9UNR7gP/HtZ1i9Uj1f9/mt5I/798Fhh6i+vLKRg4qnp4xUpH66pRmo9JP
	 0YN0X0lGYaqHBjob3u8bitnqvYLW4sKqkXrdTW4mb3MsMBQqF+G8kxNZVfuTp9s/UV2ps
	 KI+VMqIMuMiHOza/qcKQ/RVYHGh1pKTVnXJFELPCnD2inAvTgBRW8oMxfTilEO5G+Luqz
	 nogzq3ie9+HTmRTKGUu3aKGyFbg0T392TMTS8IfvEmYKWI2lb5CWNDT1xwXueRV47qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409114;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4wtPS7AS1CAUxfFz9c1sQKBp04QynGwiauuDtcG/j2M=;
	b=3Jq6eQF90vNorYHavJWY6UFhQn5rkNKCKSx8Y79vnMk6RYdltE5l5l4UQ5PskBVsuKuz
	 QmtByhMroOD7miNKvpneyP6AFTEsyxdeCPTtXN3cvlC/zGCFljBzJEdQrbuJYgz1Gfnyq
	 hfZXBCfOjsXHLVcwvXQv3D3NuYcVWhlI6hwmA7xVqcAp7zUpmN+eYAlKd2C14kyrDYGPw
	 Co8lcZD4fIJexO2U1IOLPiiC99Re1yor4v0b61EVeeGTFLnXlZqSh2ong3ZrDP0EkR3Ua
	 /ynxvbyZLlTrTC6EjC5RhF/hiYnkbXrMSUFjisP5NJ6ba12kfhyeFPGS/YRwoXsPzjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5AJ9Q0c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C43606A326;
	Wed, 16 Dec 2026 08:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5AJ9Q0c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0BDE1F00936;
	Wed, 16 Dec 2026 08:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409113;
	bh=4wtPS7AS1CAUxfFz9c1sQKBp04QynGwiauuDtcG/j2M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q5AJ9Q0cHNGyfIOiNqR49/neUM2dvNoEpBHNZgvqzJ7Ugn1gNiHbzZi3wKtdYRrim
	 VdqJcJqjha2TQLuUej1v0nM3v/GGJnU7chVU7sDpy7gCenNverI5gTEqyqDwNphLkz
	 1lHyk2ejOKDEca8gPOQyooPNroMsOOYFG/KvRpCTVAa8apZE7G4iMXJ0QpzK9kpqJ4
	 +FVQwqjCGcClYKndHQ88BzIFaEWCW86Sl7r4SMnGbbbkZwmLsWAg6ai3GiMPjK3sz0
	 rQSq8O80rdNJVP3LAuBUj7D5wZYE+LS6YizuLZN6dPFZ+tzor8ryDXZYtbfA+mASFE
	 E7u3kNG7mFd8A==
Subject: Re: [PATCH net-next v2 2/3] net: bridge: switchdev: replay the whole
 MDB of a port
From: netdev-bot+sashiko@kernel.org
To: admin@wizle.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, razor@blackwall.org,
 idosch@nvidia.com, andrew@lunn.ch, olteanv@gmail.com, willemb@google.com,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 jensemil.schulzostergaard@microchip.com, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org
Date: Wed, 16 Dec 2026 08:18:32 +0000
Message-ID: <179740911236.3136.11930631334141995537@kernel.org>
In-Reply-To: <20261211-mdb-pair-v2-2-fff1f724b311@wizle.tech>
References: <20261211-mdb-pair-v2-2-fff1f724b311@wizle.tech>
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

- [Medium] The patch makes the MDB deletion replay best effort only for
  errors returned by the notifier.
- [Medium] net: bridge: br_switchdev_mdb_replay() writes lan966x HW MDB
  with MC off
- [Low] The commit fixes a user-visible MDB replay bug that has existed
  for a long time, but it has no Fixes: tag.

--

net: bridge: switchdev: replay the whole MDB of a port

This commit removes the early return in br_switchdev_mdb_replay() that
skipped the MDB replay while multicast snooping is disabled. It also makes
the deletion replay keep going past entries whose notifier call fails, since
there is nothing to roll back on a deletion.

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
With this check gone, the adding replay now delivers
SWITCHDEV_PORT_OBJ_ADD for the permanent port groups and host joins
that stay in br->mdb_list while snooping is disabled. Before this
patch no MDB addition could reach a switchdev driver in that state.
br_mdb_config_init() rejects netlink additions, br_multicast_rcv()
returns early, and this function returned 0.

Does every driver cope with MDB additions while snooping is off?
lan966x does not seem to.

When snooping is disabled, lan966x_port_mc_set(port, false) calls
lan966x_mdb_clear_entries(). That removes the MDB entries from the
switch-wide MAC table. It keeps lan966x->mdb_entries, so that
lan966x_mdb_restore_entries() can bring them back later.

lan966x_mdb_ip_add() and lan966x_mdb_l2_add() do not look at
port->mcast_ena. They always program the entry with
lan966x_mac_ip_learn() or lan966x_mac_learn().

For a plain br_add_if() this is only transient.
br_multicast_add_port() queues SWITCHDEV_ATTR_ID_BRIDGE_MC_DISABLED,
and lan966x then clears the table again.

The LAG case is different. Suppose a lan966x port joins a LAG that is
already a port of a bridge with snooping disabled.
lan966x_lag_port_join() calls switchdev_bridge_port_offload(), and the
replay adds the entries. Nothing follows to clear them:

- The LAG is already a bridge port, so br_multicast_add_port() does
  not run and no MC_DISABLED attribute is sent.
- lan966x_lag_port_join() never calls lan966x_port_mc_set().

The hardware then forwards matching multicast only to the MDB port
mask instead of flooding it to all ports. Meanwhile the bridge
believes snooping is off.

mlxsw, prestera and mlx5 check the multicast state in their add paths,
so this looks specific to lan966x. The rest of the series does not
touch lan966x.

Should lan966x be taught to skip programming the MAC table while
mcast_ena is false as part of this series? The other option is to keep
the addition replay gated on BROPT_MULTICAST_ENABLED, but that would
bring back the missed additions the commit message describes.

[Severity: Low]
This isn't a bug, but should this have a Fixes: tag?

The check removed here was added by commit 4f2673b3a2b6 ("net: bridge: add
helper to replay port and host-joined mdb entries"). Commit 9776457c784f
later moved it into br_switchdev.c.

When snooping is disabled, __br_multicast_disable_port_ctx() leaves
permanent groups in place:

    if (!(pg->flags & MDB_PG_FLAGS_PERMANENT) && ...)
            br_multicast_find_del_pg(pmctx->port->br, pg);

Host joins also stay until br_multicast_group_expired() removes them. So
the behavior described in the commit message has been present since that
commit.

Without a tag such as:

Fixes: 4f2673b3a2b6 ("net: bridge: add helper to replay port and host-joined mdb entries")

stable and backport tooling will not pick this fix up.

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
The || !adding check only covers errors from the delivery loop. What
happens when the queueing phase fails during a deletion replay?

br_switchdev_mdb_queue_one() allocates each entry under
br->multicast_lock:

    pmdb = kmemdup(&mdb, sizeof(mdb), GFP_ATOMIC);
    if (!pmdb)
            return -ENOMEM;

On failure, br_switchdev_mdb_replay() does this for both host-joined
entries and port groups:

    if (err) {
            spin_unlock_bh(&br->multicast_lock);
            goto out_free_mdb;
    }

That jump skips the br_switchdev_mdb_replay_one() loop entirely. Every
entry that was already queued is then freed without sending
SWITCHDEV_PORT_OBJ_DEL.

nbp_switchdev_unsync_objs() ignores the return value:

    br_switchdev_mdb_replay(br_dev, dev, ctx, false, blocking_nb, NULL);

The unoffload then continues, so nothing retries or reports the failure.

In that case, would the leaving port's driver keep every MDB entry it was
given? That is the symptom the commit message says it removes:

  "a port that leaves keeps entries that its driver was given."

The later commit "net: dsa: count the MDB entries of user ports" adds
dsa_port_bridge_mdb_flush(). That only walks the user port's own dp->mdbs.
It does not cover HOST_MDB entries refcounted on the CPU/DSA ports, or
non-DSA switchdev drivers.

For deletions, could the scan stop on allocation failure but still deliver
the entries that were already queued? Another option is to avoid the
per-entry atomic allocation on the deletion path.

>  	}
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-mdb-pair-v2-0-fff1f724b311%40wizle.tech
