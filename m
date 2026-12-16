Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409116;
	b=Mc6xbXsq1R26lYfmdL/IUbtdq2G51bxj94f9vvPckV5qjWpr8sjPNzRLMg4G2XgfGN8g
	 nfxmpvbwFwz+r+3MqnsE9PEn9d0xfdqOs8trEpEGzRnTV779ZqNwcZ7ewrrIjpChm1PmZ
	 atQEoQzKUSxXenOCSLTi5js//2esz+sit6EplDNeyVtnv8kq4JaB1k5P0JA8y5Jn35WjB
	 IuF2IekG/0Zie+03o0o2WE9jQ9DUyB6UY4HTB3+2P6tIR/jxH7jrWXlqCnbYIcPwlPf5t
	 oJtNw8/EfOUFSda+nnPyJ/jDZmvJssLnlgpw5faKOwwPN2iYHTn5VFdUuzCwLtZtgKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409116;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ui/sreSKyXAYqXtbY5boF1TNeKlZs00CFIXuFeOa+Ow=;
	b=SWmeHxR88SVAqYAp9lCRUy6myzSDGFhftWP9X4v9+axADduAtrD+UqGPmLqifYqRdLei
	 jpoyTWayOJO3TKpK/hj1dcc0YRSyihIPZeIHjccZmvqIllGs+GObopnFtvmGB7NQhn/pg
	 GtHoj3Qg1OBCfx+ViqyQ3PrsQjc6u8sG+usByMnw0Od+mzZwDwwKlkEq2UhpGT5KwNP1l
	 PxI/T8WF0BWb33RTY908sjaQ7red1jGs1TZJGVeA3SmWnYIxiGD887fB/OZspJeyO+wCM
	 uVxEcnwwE26ouz80X4CDEo32nd9u/G3gWBQ6qV6c4z5ck1N7MwjXR39Vo0N3RNh1mRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHiUH0b5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13071606A324;
	Wed, 16 Dec 2026 08:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHiUH0b5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FCA81F00936;
	Wed, 16 Dec 2026 08:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409115;
	bh=Ui/sreSKyXAYqXtbY5boF1TNeKlZs00CFIXuFeOa+Ow=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aHiUH0b5AqcyuADA1ASaOCmD0iN13uaBaJQTud38yxRJOmIH9LWRgYvpLTyjUGMNO
	 SRSNbqbTjEzFHdbJ8tbCRCPjRnelx5CSgl/qNUsJdM3k9FToXd4ABIsrfFAJVS3czo
	 rEamKjPp6NOgf2poLAAIjrOHt4GbqcP4vezc0pScT6ImcyyXSRyGHk+mp7CkK4/M92
	 72J1r/gQQWNGtPfVkSy9VF88jRFg8edOSUnwPZXy3k4e48ojuOm8wC9/GUjHvF9WbP
	 G2sVknbCG1mZKN1v7E2sYUUaD1Yyxll5TFPr5Tik8dawvTDhLGLiMnlpYyiVYS9SfK
	 Z3SFweIFYEYZQ==
Subject:
 Re: [PATCH net-next v2 3/3] net: dsa: count the MDB entries of user ports
From: netdev-bot+sashiko@kernel.org
To: admin@wizle.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, razor@blackwall.org,
 idosch@nvidia.com, andrew@lunn.ch, olteanv@gmail.com, willemb@google.com,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 jensemil.schulzostergaard@microchip.com, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org
Date: Wed, 16 Dec 2026 08:18:34 +0000
Message-ID: <179740911410.3136.13709385843518724317@kernel.org>
In-Reply-To: <20261211-mdb-pair-v2-3-fff1f724b311@wizle.tech>
References: <20261211-mdb-pair-v2-3-fff1f724b311@wizle.tech>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 3 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit message says the bridge "replays them all when a port
  joins or leaves, so the additions and deletions pair up".
- [High] Once the driver refuses an MDB addition, additions and deletions
  no longer pair up, so the bug the commit says it fixes is still…
- [Medium] In the dsa_port_bridge_join() rollback path, the new MDB flush
  runs after the driver has already left the bridge.
- [Medium] dsa_port_bridge_mdb_flush() only clears the leaving user
  port's own dp->mdbs list and calls ds->ops->port_mdb_del() directly.
- [Medium] net: dsa: dsa_port_bridge_mdb_flush() leaks cross-chip DSA
  link MDBs
- [Low] Commit message process concern: there is no Fixes: tag and no
  stable Cc, and the message does not name the bridge changes it depends…
- [Low] Two tracepoint comments in net/dsa/trace.h no longer match their
  callers.
- [Low] Documentation/networking/dsa/dsa.rst (lines 864-866) still says
  DSA uses bridge/LAG IDs "for the purposes of refcounting addresses on…

--

net: dsa: count the MDB entries of user ports

This commit makes DSA refcount MDB entries on user ports, as it already
does on CPU and DSA ports. The goal is that IP groups sharing a multicast
MAC no longer remove each other's hardware entry. It also adds
dsa_port_bridge_mdb_flush(), called from dsa_port_bridge_destroy(), which
deletes the entries still left when a user port leaves a bridge.

> Count the entries of user ports too. The bridge notifies switchdev of
> each group joined and left, and replays them all when a port joins or
> leaves, so the additions and deletions pair up.

[Severity: High]
Do the replayed additions and deletions still pair up when IP groups share
a MAC address? br_switchdev_mdb_queue_one() skips a replayed addition when
an equal object is already in the deferred queue:

net/bridge/br_switchdev.c:br_switchdev_mdb_queue_one() {
    ...
	if (action == SWITCHDEV_PORT_OBJ_ADD &&
	    switchdev_port_obj_act_is_deferred(dev, action, &mdb.obj)) {
		...
		return 0;
	}
    ...
}

switchdev_obj_eq() compares MDB objects only by id, orig_dev, VID and MAC.
It has no notion of the IP group.

Take bond0 as a bridge port with group B joined. An IGMP join for group A
(same MAC) has just been queued as a deferred addition. A DSA port is then
enslaved to bond0 before the deferred worker runs. The replay skips A,
which is correct. It also skips B, because B compares equal to A's queued
object.

Only A's addition reaches dsa_port_do_mdb_add(), so the refcount is 1
while two groups are joined. When A leaves, dsa_port_do_mdb_del() drops
the count to 0, and port_mdb_del() removes the MAC while B still needs it.

The same thing seems to happen when a deferred deletion of A is still
pending while the replay adds B. Deletions are not checked against the
queue.

Isn't this the same failure the patch sets out to fix, reached through
the replay path?

[Severity: Low]
This isn't a bug, but the commit message doesn't name the bridge changes
this pairing relies on:

  afceba3dd567 ("net: bridge: mdb: notify switchdev only when a group is
  joined or left")
  a98b1749c344 ("net: bridge: switchdev: replay the whole MDB of a port")

Without them, user ports would over-count on every IGMPv3/MLDv2 change
notification and on every replace. Could the commit message mention these
dependencies, so the patch is not backported on its own? There is no
Fixes: tag or stable Cc either, which may be on purpose given the
dependency.

> diff --git a/Documentation/networking/dsa/dsa.rst b/Documentation/networking/dsa/dsa.rst
> index 7edfdd555f058..ab3462496da83 100644
> --- a/Documentation/networking/dsa/dsa.rst
> +++ b/Documentation/networking/dsa/dsa.rst
> @@ -1013,7 +1013,9 @@ Bridge VLAN filtering
>  - ``port_mdb_add``: bridge layer function invoked when the bridge wants to install
>    a multicast database entry. The switch hardware should be programmed with the
>    specified address in the specified VLAN ID in the forwarding database
> -  associated with this VLAN ID.
> +  associated with this VLAN ID. DSA counts the entries of every port, so that
> +  IP groups which map to the same address install it once and remove it with
> +  the last of them.

[Severity: Low]
The FDB isolation section of this file still says DSA uses the bridge and
LAG IDs "for the purposes of refcounting addresses on shared ports". That
now contradicts the sentence added here. Should it be updated, since
multicast entries on user ports are also refcounted per db?

The comment above dsa_tree_teardown_ports() in net/dsa/dsa.c likewise
says the refcounting is kept on the shared ports only.

[ ... ]

> diff --git a/net/dsa/port.c b/net/dsa/port.c
> index 54c9709840952..75c07fe1069a8 100644
> --- a/net/dsa/port.c
> +++ b/net/dsa/port.c
> @@ -463,6 +463,7 @@ static void dsa_port_bridge_destroy(struct dsa_port *dp,
>  {
>  	struct dsa_bridge *bridge = dp->bridge;
>  
> +	dsa_port_bridge_mdb_flush(dp);
>  	dp->bridge = NULL;
>  
>  	if (!refcount_dec_and_test(&bridge->refcount))

[Severity: Medium]
Can the join rollback path call port_mdb_del() after the driver has
already left the bridge? dsa_port_bridge_leave() calls
dsa_port_bridge_destroy() before it broadcasts DSA_NOTIFIER_BRIDGE_LEAVE.
The rollback in dsa_port_bridge_join() does the opposite:

net/dsa/port.c:dsa_port_bridge_join() {
    ...
out_rollback_unbridge:
	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
out_rollback:
	dsa_port_bridge_destroy(dp, br);
	return err;
}

This is the case the commit message gives for the flush ("an addition
replay that failed partway is not undone"). switchdev_bridge_port_offload()
fails after some MDB additions were replayed, or the later FDB replay
fails. The counted entries are then flushed only after the driver's
port_bridge_leave() has run.

On felix/ocelot, ocelot_port_bridge_leave() clears ocelot_port->bridge and
sets bridge_num to -1. Suppose the bridge is VLAN-unaware (vid 0) and this
is its only ocelot port. ocelot_port_mdb_del() then calls
ocelot_vlan_unaware_pvid(), which hits:

	bridge_num = ocelot_bridge_num_find(ocelot, bridge);
	if (WARN_ON(bridge_num < 0))
		return 0;

The lookup with VID 0 misses, and ocelot_port_mdb_del() returns -ENOENT.
dsa_port_bridge_mdb_flush() frees the tracking entry whatever
port_mdb_del() returns. Doesn't that leak the struct ocelot_multicast, its
PGID and the MAC table entry, with nothing left to delete them later?

Should the flush also run before DSA_NOTIFIER_BRIDGE_LEAVE on the rollback
path?

> diff --git a/net/dsa/switch.c b/net/dsa/switch.c
> index e9bef66fea317..c8c9e260ea704 100644
> --- a/net/dsa/switch.c
> +++ b/net/dsa/switch.c

[ ... ]

> @@ -225,20 +220,13 @@ static int dsa_port_do_mdb_del(struct dsa_port *dp,
>  	int port = dp->index;
>  	int err = 0;
>  
> -	/* No need to bother with refcounting for user ports */
> -	if (!(dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp))) {
> -		err = ds->ops->port_mdb_del(ds, port, mdb, db);
> -		trace_dsa_mdb_del_hw(dp, mdb->addr, mdb->vid, &db, err);
> -
> -		return err;
> -	}
> -
>  	mutex_lock(&dp->addr_lists_lock);
>  
>  	a = dsa_mac_addr_find(&dp->mdbs, mdb->addr, mdb->vid, db);
>  	if (!a) {
>  		trace_dsa_mdb_del_not_found(dp, mdb->addr, mdb->vid, &db);
> -		err = -ENOENT;
> +		/* The driver may have refused to offload it to a user port */
> +		err = dsa_port_is_user(dp) ? -EOPNOTSUPP : -ENOENT;
>  		goto out;
>  	}

[Severity: High]
Can a refused addition still throw off the count? If port_mdb_add() fails
for group A on a user port, dsa_port_do_mdb_add() keeps no record. For
RTM_DELMDB, br_switchdev_mdb_notify() still sends A's deletion later.

Now suppose group B, which has the same multicast MAC, is added
successfully once the table has room again. It creates a record with
refcount 1. When A leaves or times out, dsa_port_do_mdb_del() looks up
only (addr, vid, db) and finds B's record. refcount_dec_and_test() reaches
0, and port_mdb_del() removes the MAC while B is still joined.

The commit message says the deletion of a refused entry "returns
-EOPNOTSUPP, as it is not offloaded there". That seems to hold only if no
other group installs the same MAC in between. Is that case handled
somewhere?

[ ... ]

> +void dsa_port_bridge_mdb_flush(struct dsa_port *dp)
> +{
> +	struct dsa_db db = {
> +		.type = DSA_DB_BRIDGE,
> +		.bridge = *dp->bridge,
> +	};
> +	struct dsa_switch *ds = dp->ds;
> +	struct dsa_mac_addr *a, *tmp;
> +
> +	if (!ds->fdb_isolation)
> +		db.bridge.num = 0;
> +
> +	mutex_lock(&dp->addr_lists_lock);
> +
> +	list_for_each_entry_safe(a, tmp, &dp->mdbs, list) {
> +		struct switchdev_obj_port_mdb mdb = {
> +			.vid = a->vid,
> +		};
> +		int err;
> +
> +		if (!dsa_db_equal(&a->db, &db))
> +			continue;
> +
> +		ether_addr_copy(mdb.addr, a->addr);
> +		err = ds->ops->port_mdb_del(ds, dp->index, &mdb, db);

[Severity: Medium]
Does this undo only part of the leftover additions on cross-chip trees? A
user port's addition goes through dsa_port_mdb_add()->dsa_port_notify() to
every switch in the tree. On the other switches, dsa_switch_mdb_add()
counts it on the DSA link towards the user port:

	int port = dsa_towards_port(ds, info->dp->ds->index, info->dp->index);

The flush clears only the local dp->mdbs and calls only the local driver.
The commit message gives two cases: an addition replay that fails partway
and goes through out_rollback_unbridge, and a deferred addition that lands
after the replayed deletions. In both, wouldn't the DSA-link entries on
the other switches keep their refcounts and stay programmed?

Would going through DSA_NOTIFIER_MDB_DEL cover those too?

> +		trace_dsa_mdb_del_hw(dp, a->addr, a->vid, &db, err);
> +		list_del(&a->list);
> +		kfree(a);
> +	}
> +
> +	mutex_unlock(&dp->addr_lists_lock);
> +}

[Severity: Medium]
Does the flush leave the other switches of the tree behind? A user
port's addition goes through dsa_port_mdb_add(), which sends
DSA_NOTIFIER_MDB_ADD to the whole tree via dsa_port_notify(). On every
switch other than dp->ds, dsa_switch_mdb_add() resolves the port with
dsa_towards_port(). It then counts the entry on the DSA link towards
the user port and programs it in that switch's hardware.

dsa_port_bridge_mdb_flush() only walks the local dp->mdbs and calls
only the local driver's port_mdb_del(). It frees each entry without
looking at refcount_read(&a->refcount). The DSA link entries on the
remote switches never get a matching deletion, so they keep that many
references. They also stay on the link's mdbs list until the switch is
torn down, and stay programmed in hardware. The multicast MAC then
keeps being forwarded across the inter-switch link after the port has
gone.

Those are the two leftover cases the flush was added for. One is an
addition replay that failed partway in dsa_port_bridge_join(). The
other is a deferred addition delivered after the replayed deletions.
The remote links already leaked in those cases before this patch, but
the new helper cleans up only the local half.

Would it be better to go through DSA_NOTIFIER_MDB_DEL, once for each
remaining reference? That would have to happen outside
dp->addr_lists_lock, since dsa_tree_notify() comes back into
dsa_port_do_mdb_del() for dp itself and takes the same lock.

[ ... ]

> diff --git a/net/dsa/trace.h b/net/dsa/trace.h
> index 83f3e5f784917..9e556ca4cc67e 100644
> --- a/net/dsa/trace.h
> +++ b/net/dsa/trace.h

[ ... ]

> @@ -67,8 +67,8 @@ DEFINE_EVENT(dsa_port_addr_op_hw, dsa_mdb_add_hw,
>  		      u16 vid, const struct dsa_db *db, int err),
>  	     TP_ARGS(dp, addr, vid, db, err));
>  
> -/* Delete unicast/multicast address from hardware, either on user ports or
> - * when the refcount on shared ports reaches 0
> +/* Delete unicast/multicast address from hardware, either unicast on user
> + * ports or when the refcount reaches 0
>   */

[Severity: Low]
dsa_port_bridge_mdb_flush() fires trace_dsa_mdb_del_hw() for entries whose
refcount has not reached 0, so this comment no longer matches its callers.

The comment above dsa_fdb_del_not_found/dsa_mdb_del_not_found also still
reads:

/* Attempt to delete a unicast/multicast address on shared ports for which
 * the delete operation was called more times than the addition
 */

dsa_port_do_mdb_del() now emits that event on user ports as well,
including for additions the driver refused. Should both comments be
updated?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-mdb-pair-v2-0-fff1f724b311%40wizle.tech
