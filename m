Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987877;
	b=PI/douYtrfzcEcBJ9mWQBLt3szmvdSnjAe10QKcT+WFjqWKr3/bu/Be29Eoj82QDwGER
	 JLIe1VOlUvTTc9JAvVGVu3949tPGHNsFHQoq461jlNSsywugFVSnMV7WPrZJIOOavhPvS
	 Bwx4Qx1hWcTYfWLYCwNjZv695eEOjWSMWrzo9PBmnW1AGZj2W43J1+aRJ2INeibsM8vDL
	 9JTFvyMMvLdHTijG3Ye2eXImwxC4LlHi+sQSQKJ5UPyATvGEb+vY8aw5WONcbYDm7l5AI
	 Adpgaaxs9ZPZTCNfC0ZZccsjI6CBvl89SERsOCoD4Hd5WnH3RuZibzSfT8SJIFGjLAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987877;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ywPb0N0zjCamTjZVFonrJqNPnfmkcbmX3+5VPwX4Ukc=;
	b=o4K164fto33WlCuFeCD9WjS06Jh3qCGB3g5e8o33Cq4s3iB+dXzS5sofIYCgHvQFoH1f
	 KmR/tjXjlZPSUj+S7XgP0MJ5XRu4ZsIFT0a635qfQvVGdlemt0fO1U7yzR6SYxGIgvTm8
	 fb7NgEqj1/s7X5jombWER9m9gMZqVT/l7DvzG0scNzX/yiQhN+WhRd1pRkSzXp4Fd8bLm
	 iCc/AJAIl9wNLSqk1opuJBBdrxpySlzkqZfVnfEI2Xgld36RHzMmNOAim67TU5o5Xi7yx
	 aKTmwsBL2U/eVu+xJ+r+v3sD/m6/Xd152pxZ4RCOiNhIWzybzWJxl8GZXud1vLJ3Mnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAsvOXPF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65A9606A31A;
	Fri, 11 Dec 2026 11:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAsvOXPF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DFD71F00A06;
	Fri, 11 Dec 2026 11:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987877;
	bh=ywPb0N0zjCamTjZVFonrJqNPnfmkcbmX3+5VPwX4Ukc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QAsvOXPF6cq5qRrz1kZeKdxlPxBzRlMMxI4ErvtS8pDSS1m/2gJDOuWtHJmcuZBw3
	 0JqyD13Pay0uQ7z3/+JDu9tiGB7oX4kRldBNUh1SeOMzGMbCRFo3OVK5htDIx/Q+v5
	 fimHheviDqE27fiC3j33LDSeiun69KBNZL6CeIgGdpHFFN9pDM/9NqpnrVYEBB+hYJ
	 oaHCf2yodp9FQBIwY4f0N3sntuyD7HM6o1QyczUIB+wlVug09zz7AqSZd8mplqVxPS
	 Sh+KOlaGRUCQfHTLQFFjnvqoUzgFy3o/HboJr72Z4aM8gVnTdZaazxywTE1KiYJYk1
	 yADclyYNEldEw==
Subject:
 Re: [PATCH net-next 4/4] net: dsa: count the MDB entries of user ports
From: netdev-bot+sashiko@kernel.org
To: admin@wizle.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, razor@blackwall.org,
 idosch@nvidia.com, andrew@lunn.ch, olteanv@gmail.com, willemb@google.com,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 jensemil.schulzostergaard@microchip.com, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org
Date: Fri, 11 Dec 2026 11:17:55 +0000
Message-ID: <179698787586.3148.9067066801382735339@kernel.org>
In-Reply-To: <20261208-mdb-pair-v1-4-eb19e70f21de@wizle.tech>
References: <20261208-mdb-pair-v1-4-eb19e70f21de@wizle.tech>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] On user ports, DSA does not count an MDB addition the driver
  refused, but the bridge still sends that group's deletion.
- [Medium] The patch adds per-user-port DSA state (dp->mdbs entries keyed
  by {DSA_DB_BRIDGE, bridge.num}).
- [Medium] The bridge's MDB replay skips an addition if one with the same
  MAC and VID is already in the switchdev deferred queue.
- [Medium] net: bridge: softirq MDB del races with
  nbp_switchdev_unsync_objs()
- [Low] The comment on struct dsa_port in include/net/dsa.h still says
  the addr_lists_lock/fdbs/mdbs lists are 'only valid on CPU ports and…
- [Low] The tracepoint comments in net/dsa/trace.h no longer match the
  MDB events for user ports: - dsa_mdb_add_hw/dsa_mdb_del_hw are…
- [Low] The commit fixes a user-visible bug: the switch stops forwarding
  a multicast group to a user port while that group is still joined.

--

net: dsa: count the MDB entries of user ports

This commit removes the user port bypass in dsa_port_do_mdb_add() and
dsa_port_do_mdb_del(), so MDB entries are now reference counted on user
ports as well as on CPU and DSA ports. A deletion of an uncounted entry
returns -EOPNOTSUPP on user ports. A driver failure on deletion from a
user port drops the entry anyway.

> diff --git a/Documentation/networking/dsa/dsa.rst b/Documentation/networking/dsa/dsa.rst
> index 7edfdd555f058..ab3462496da83 100644
> --- a/Documentation/networking/dsa/dsa.rst
> +++ b/Documentation/networking/dsa/dsa.rst
> @@ -1013,7 +1013,9 @@ Bridge VLAN filtering

[ ... ]

>    a multicast database entry. The switch hardware should be programmed with the
>    specified address in the specified VLAN ID in the forwarding database
> -  associated with this VLAN ID.
> +  associated with this VLAN ID. DSA counts the entries of every port, so that
> +  IP groups which map to the same address install it once and remove it with
> +  the last of them.

[Severity: Low]
This isn't a bug, but a couple of other places still describe the old
behaviour. The comment on struct dsa_port in include/net/dsa.h says:

	/* List of MAC addresses that must be forwarded on this port.
	 * These are only valid on CPU ports and DSA links.
	 */
	struct mutex		addr_lists_lock;
	struct list_head	fdbs;
	struct list_head	mdbs;

The "Address databases" section of this same file also still says the
bridge and LAG IDs exist "for the purposes of refcounting addresses on
shared ports". That now contradicts the text added above.

Should both be updated, now that addr_lists_lock and dp->mdbs are used on
user ports too? dp->fdbs is still unused there.

[ ... ]

> diff --git a/net/dsa/switch.c b/net/dsa/switch.c
> index e9bef66fea317..5e06150c69bc9 100644
> --- a/net/dsa/switch.c
> +++ b/net/dsa/switch.c
> @@ -173,14 +173,9 @@ static int dsa_port_do_mdb_add(struct dsa_port *dp,
>  	int port = dp->index;
>  	int err = 0;
>
> -	/* No need to bother with refcounting for user ports */
> -	if (!(dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp))) {
> -		err = ds->ops->port_mdb_add(ds, port, mdb, db);
> -		trace_dsa_mdb_add_hw(dp, mdb->addr, mdb->vid, &db, err);
> -
> -		return err;
> -	}
> -
> +	/* Counted on user ports too: IP groups that share a MAC address each
> +	 * add it.
> +	 */

[Severity: Medium]
Can a deletion also get lost when a port leaves the bridge while the
multicast timers are running?

Earlier in this series, nbp_switchdev_unsync_objs() was changed to
call switchdev_deferred_process() before br_switchdev_fdb_replay() and
br_switchdev_mdb_replay(), and it no longer flushes the deferred queue
after them.

nbp_switchdev_unsync_objs() runs under rtnl_lock() with BHs enabled,
from NETDEV_PRECHANGEUPPER. One path is a DSA user port leaving a
bridged LAG (dsa_port_pre_lag_leave() -> dsa_port_pre_bridge_leave() ->
switchdev_bridge_port_unoffload()). The other is
netdev_upper_dev_unlink() in del_nbp(), before br_multicast_del_port()
runs.

Between that flush and br_switchdev_mdb_replay() taking
br->multicast_lock, another CPU can run
br_multicast_port_group_expired(), br_multicast_group_expired() or an
IGMP/MLD leave in softirq. These take only br->multicast_lock. They
unlink the port group from mp->ports, or clear mp->host_joined. Then
they call br_mdb_notify() with RTM_DELMDB, which queues a deferred
SWITCHDEV_PORT_OBJ_DEL.

The deletion replay then no longer sees the group and sends nothing
for it. The queued deletion only runs once rtnl_lock() is released.
By then the port has been unlinked and dsa_port_bridge_leave() has
cleared dp->bridge. The port is no longer a lower of the LAG, and for
the host MDB dsa_port_offloads_bridge_dev() fails. So
dsa_port_do_mdb_del() is never called.

With this patch, user ports keep a struct dsa_mac_addr on dp->mdbs
for each MDB entry, and only a matching deletion removes it. A lost
deletion now leaves that entry, and the hardware entry, in place until
dsa_switch_release_ports().

The port may later join a bridge with the same dsa_db, or any bridge
when ds->fdb_isolation is not set. A new addition of that MAC/VID then
only bumps the refcount and never reaches port_mdb_add(). The last
deletion never reaches port_mdb_del() either. For the host MDB, the
CPU port entry and the dev_mc_add() filter on the conduit are also
left behind.

Putting the flush back after the replays would deliver a deletion
twice when the group goes away after the replay scan. The refcount
cannot absorb that either. How do you intend to close this window?

[Severity: Low]
This fixes a forwarding problem that users can see, but the commit has no
Fixes: tag. The user port bypass removed here was introduced by:

161ca59d39e9 ("net: dsa: reference count the MDB entries at the cross-chip notifier level")

and took its current form in 9538ebce88ff ("net: dsa: add trace points
for FDB/MDB operations").

Should a Fixes: tag be added? This patch seems to rely on the earlier
patch in the series ("net: bridge: mdb: notify switchdev only when a
group is joined or left") for additions and deletions to pair up. Could
that dependency be noted as well, for stable backports?

>  	mutex_lock(&dp->addr_lists_lock);
>
>  	a = dsa_mac_addr_find(&dp->mdbs, mdb->addr, mdb->vid, db);

[Severity: Medium]
On user ports, entries on dp->mdbs are now removed only by a matching
deletion. Nothing flushes them when the port leaves the bridge. The
commit message relies on this pairing:

  The bridge notifies switchdev of each group joined and left, and
  replays them all when a port joins or leaves, so the additions and
  deletions pair up.

Does the pairing hold on the bridge error paths? Some of them seem to
deliver additions with no matching deletions.

First, br_switchdev_mdb_queue_one() allocates each replayed object with
GFP_ATOMIC:

	pmdb = kmemdup(&mdb, sizeof(mdb), GFP_ATOMIC);
	if (!pmdb)
		return -ENOMEM;

If this fails during the deletion replay, br_switchdev_mdb_replay()
returns before it delivers any deletion. nbp_switchdev_unsync_objs()
ignores the error.

Second, the addition replay in nbp_switchdev_sync_objs() can stop at an
error other than -EOPNOTSUPP, such as -ENOSPC from the driver. A later
FDB replay can also fail. In both cases br_switchdev_port_offload() only
calls nbp_switchdev_del(), and the additions already delivered are not
undone.

Third, when switchdev_bridge_port_offload() fails in
dsa_port_bridge_join(), the code jumps to out_rollback_unbridge and skips
switchdev_bridge_port_unoffload().

The leftover entries stay until dsa_switch_release_ports(). Without
fdb_isolation, dsa_port_mdb_add() forces the database number to 0:

	if (!dp->ds->fdb_isolation)
		info.db.bridge.num = 0;

So the entries match additions from any later bridge. With fdb_isolation
they match when a bridge number is reused.

A later addition of the same MAC/VID would then only do refcount_inc()
here and never reach port_mdb_add(). The final deletion would never reach
port_mdb_del() either.

Before this patch, a missed deletion on a user port left at most a stale
hardware entry, and later add/del pairs still reached the driver. Could
this now leave multicast entries stuck in hardware, or hide a new
addition from the driver?

[Severity: Medium]
There's also the replay elision in br_switchdev_mdb_queue_one():

	if (action == SWITCHDEV_PORT_OBJ_ADD &&
	    switchdev_port_obj_act_is_deferred(dev, action, &mdb.obj)) {
		...
		return 0;
	}

switchdev_port_obj_act_is_deferred() relies on switchdev_obj_eq(). For
MDB objects that compares only the VID and the MAC, not the IP group:

	return ma->vid == mb->vid &&
		ether_addr_equal(ma->addr, mb->addr);

Now that user ports count one reference per IP group, can this
undercount? Take groups G1 and G2 that share a MAC on a bond that is a
bridge port:

  - G2's addition has already been delivered to the existing lower ports.
  - G1's addition, queued by IGMP snooping in softirq, is still in the
    switchdev deferred queue.
  - A new DSA port joins the bond. This triggers a replay with
    dev = bond and ctx = dp.

The pending G1 addition compares equal to both G1 and G2, so the replay
skips both. The deferred G1 addition later runs with a NULL ctx and
reaches every lower port. The new port ends up at refcount 1, while the
older ports are at 2.

When G1 is left, the new port's count drops to 0 and port_mdb_del() runs,
although G2 is still joined on the bond. Would that LAG member then stop
forwarding G2?

[ ... ]

> @@ -225,20 +220,13 @@ static int dsa_port_do_mdb_del(struct dsa_port *dp,

[ ... ]

>  	mutex_lock(&dp->addr_lists_lock);
>
>  	a = dsa_mac_addr_find(&dp->mdbs, mdb->addr, mdb->vid, db);
>  	if (!a) {
>  		trace_dsa_mdb_del_not_found(dp, mdb->addr, mdb->vid, &db);
> -		err = -ENOENT;
> +		/* The driver may have refused to offload it to a user port */
> +		err = dsa_port_is_user(dp) ? -EOPNOTSUPP : -ENOENT;

[Severity: High]
What happens when the refused group shares its MAC with another group
that was added successfully?

dsa_mac_addr_find() matches only the MAC, VID and db. So this
-EOPNOTSUPP branch is taken only if no other group has created an entry
in the meantime. Take groups A and B that map to the same MAC on a user
port:

1. A's addition fails in dsa_port_do_mdb_add(). Either port_mdb_add()
   returns an error such as -ENOSPC from a full table, or kzalloc_obj()
   fails. Nothing goes on dp->mdbs.

2. B's addition succeeds later and creates an entry with refcount 1.

3. A is left. The bridge still sends its deletion:

   br_multicast_del_pg()
     br_mdb_notify(RTM_DELMDB)
       br_switchdev_mdb_notify()
         switchdev_port_obj_del()

   br_switchdev_mdb_notify() does not check MDB_PG_FLAGS_OFFLOAD_FAILED
   first.

4. dsa_port_do_mdb_del() finds B's entry here and refcount_dec_and_test()
   drops it to 0. port_mdb_del() removes the hardware entry, and the list
   entry is freed.

B is still joined, but the switch stops forwarding it to the port. That
is the failure this patch sets out to fix.

The commit message says:

  An entry whose addition the driver refused is not counted, and its
  deletion on a user port returns -EOPNOTSUPP, as it is not offloaded
  there.

Is that still true once another group with the same MAC has been added?

>  		goto out;
>  	}

[Severity: Low]
This isn't a bug, but the tracepoint comments in net/dsa/trace.h still
describe the old split. The comment above dsa_mdb_add_hw and
dsa_mdb_del_hw reads:

/* Add unicast/multicast address to hardware, either on user ports
 * (where no refcounting is kept), or on shared ports when the entry
 * is first seen and its refcount is 1.
 */

dsa_mdb_add_bump and dsa_mdb_del_drop are described as shared port
events. dsa_mdb_del_not_found is described as a delete "on shared ports
for which the delete operation was called more times than the addition".

With this patch these events fire on user ports too. On a user port,
dsa_mdb_del_not_found can now be the expected "driver refused the
addition" case from the comment above. The FDB variants still match the
comments, because dsa_port_do_fdb_add() and dsa_port_do_fdb_del() keep
their user port bypass.

Could these comments be updated to say how the MDB events now differ
from the FDB ones?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-mdb-pair-v1-0-eb19e70f21de%40wizle.tech
