Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409112;
	b=32GEquJP78+ajNBIvR26IC+WAMNfM7zGN0UZipITcL4aLqnf4/aVDaiYjrmkxn2gGs43
	 Ov26mBpztW8sJpHvZvjbGNcClnRDwTo/d3gtjVLiqRUCskiNFZG2vJOqipTASREaR+P9q
	 DDer+78OB2ToEgtffsOaN4XrNja0OUTvlib5iW5ocXnWTV4RQjcCf8Re+Hz15boKURGU3
	 iOy1QxhrZjXpKuX+fHfBIbsSE17aBq7YK/6s74/kGFzz1PozyU9hwjSjD0Zd970/xjMNt
	 co6h3ct236W4t6WldgS1Jm1ma0jbIqIhKqhPGMs4bWbLqajP8hqe6QzbF1IlxCPEIpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409112;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YiAT8l0CaVtIdzORzIejUoV8AZX9vrsfY1MEpSrV6/c=;
	b=t3n6zJlvHgPrrqffGCtsckGPUqPjIKfQhg7XMvs/mPwTcWjmG4QDYsoGE5DbFk3ljUb8
	 HE3CZRSR1ePCw4Bw4JuXi6jT48rYkRC1/x3H4WMFvvexV/t1tytQsmDQVGefzujM/Drlt
	 0CUWkaQxHj505zn4pNJk7qxCtM+LR3m8h3jeaCOb7+ThEFojMMM2+G8Gaf/cy2Kohq/1z
	 9vIEja8FB4jhg54nhxGf1o9nowBHzXOuxkNW8jGFW/PnSJ5MuPPohy3R8ZWTn4nEEaeQn
	 E2yikC3Aa9JVZo8XFKGsAJyuQ7Mb1Uf0rrnvvzI8hQsBvGpZtyMxYwjgSJ7TGzCg5xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqH79nWT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2931606A31F;
	Wed, 16 Dec 2026 08:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqH79nWT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239371F00936;
	Wed, 16 Dec 2026 08:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409112;
	bh=YiAT8l0CaVtIdzORzIejUoV8AZX9vrsfY1MEpSrV6/c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZqH79nWTDggTVydUHAB6xVkPdgo5SuQHftaOkrpCvokDGm/l5zRvCXRASL4E4vj9j
	 8zEPecuUGL2LLjHCoMUHWieY1NRw1uaKX6gWPDA3tLFvIXaMW57Sd04tmNIQsDrGIM
	 JUuJB5plIkyq+zpWaUd1KSW/ZbXUCwzuhsXmWJcjGCvqs2bow1/IqZFkWu1gbst5An
	 5dQKlyDUmHX1f7WG6WMzqrM9gEmt/c60TW6044+7U9UK6cyLH72HDMjlChfX3iPgn7
	 Y2loIDMpxbh4oy3ADMrSq9CkULhJtqNC1zGXZvOHzjFpAsj9hccMeEOOPllXz/kcwZ
	 7ET58AlFBV0/Q==
Subject: Re: [PATCH net-next v2 1/3] net: bridge: mdb: notify switchdev only
 when a group is joined or left
From: netdev-bot+sashiko@kernel.org
To: admin@wizle.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, razor@blackwall.org,
 idosch@nvidia.com, andrew@lunn.ch, olteanv@gmail.com, willemb@google.com,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 jensemil.schulzostergaard@microchip.com, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org
Date: Wed, 16 Dec 2026 08:18:30 +0000
Message-ID: <179740911063.3136.2634593883013992242@kernel.org>
In-Reply-To: <20261211-mdb-pair-v2-1-fff1f724b311@wizle.tech>
References: <20261211-mdb-pair-v2-1-fff1f724b311@wizle.tech>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The series claims that switchdev's MDB additions and deletions
  now pair up.
- [Medium] After this patch a port group's switchdev addition is sent
  exactly once, when the group is created, and nothing ever re-sends it.
- [Low] The patch fixes a real, user-visible bug but has no Fixes: tag
  and no Cc: stable.

--

net: bridge: mdb: notify switchdev only when a group is joined or left

This patch stops sending switchdev MDB additions when an existing port
group or host join changes. Those changes are a replace, IGMPv3/MLDv2
source or filter mode changes, the group timer switching to INCLUDE, and
block/unblock. They now go to user space only, through the renamed
br_mdb_change_notify(), and a netlink replace keeps the offload flags the
port group already had.

Link: https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/

> DSA counts the MDB entries of CPU and DSA ports, and an entry added
> more often than deleted stays there for good.

[Severity: Low]
This describes a leak that the network can trigger. An IGMPv3 report that
changes the source list takes this path before the patch:

br_ip4_multicast_igmp3_report()
  br_mdb_notify(RTM_NEWMDB)
    br_switchdev_mdb_notify()
      switchdev_port_obj_add()
        dsa_port_do_mdb_add()
          refcount_inc(&a->refcount)

Should the patch carry Fixes: tags, and maybe Cc: stable, so backporters
know which kernels are affected? Possible targets are the commits that
added the IGMPv3/MLDv2 change notifications, the MDB replace support and
the DSA MDB refcounting.

> diff --git a/net/bridge/br_mdb.c b/net/bridge/br_mdb.c
> index be65976c2f32f..783551842abec 100644
> --- a/net/bridge/br_mdb.c
> +++ b/net/bridge/br_mdb.c
> @@ -555,9 +555,13 @@ void br_mdb_notify(struct net_device *dev,
>  	__br_mdb_notify(dev, mp, pg, type, true);
>  }
>  
> -void br_mdb_flag_change_notify(struct net_device *dev,
> -			       struct net_bridge_mdb_entry *mp,
> -			       struct net_bridge_port_group *pg)
> +/* Switchdev learns only that the host or a port joins or leaves a group, so
> + * that its additions and deletions pair up: its MDB object has the MAC address
> + * and the VID only. Other changes of an entry go to user space alone.
> + */

[Severity: High]
Do additions and deletions really pair up once (S, G) entries are host
joined?

br_multicast_sg_host_state() and br_multicast_star_g_host_state() copy the
(*, G) host join into (S, G) entries without telling switchdev:

net/bridge/br_multicast.c:br_multicast_sg_host_state() {
    ...
	sg_mp->host_joined = true;
}

net/bridge/br_multicast.c:br_multicast_star_g_host_state() {
    ...
			sg_mp->host_joined = star_mp->host_joined;
    ...
}

Other paths still treat that flag as a host join that switchdev knows
about. br_switchdev_mdb_replay() queues a HOST_MDB add or delete for every
entry with host_joined set, (S, G) entries included:

	hlist_for_each_entry(mp, &br->mdb_list, mdb_node) {
		...
		if (mp->host_joined) {
			err = br_switchdev_mdb_queue_one(&mdb_list, dev, action,
							 SWITCHDEV_OBJ_ID_HOST_MDB,
							 mp, br_dev);

__br_mdb_del() also sends a HOST_MDB deletion for an (S, G) host entry.
br_mdb_del() has no check like the "Groups with sources cannot be manually
host joined" check in br_mdb_add():

	if (entry->ifindex == mp->br->dev->ifindex && mp->host_joined) {
		br_multicast_host_leave(mp, false);
		err = 0;
		br_mdb_notify(br->dev, mp, NULL, RTM_DELMDB);

br_switchdev_mdb_populate() maps (S, G) and (*, G) to the same (MAC, VID).
DSA refcounts that key on the CPU port for host MDB entries.

Take IGMPv3 with DSA user ports P1 and P2:

  bridge host joins (*, G)       -> CPU port refcount 2 (P1, P2)
  INCLUDE{S} report for G on P1  -> (S, G) host_joined set silently
  P2 leaves the bridge           -> replay deletes HOST_MDB for both
                                    (*, G) and (S, G), refcount 0

The host is still joined, but the CPU port has been removed from MAC(G).

The reverse order gives the opposite problem. A port joins and the replay
adds the (S, G) host entry. Then a (*, G) host leave clears the (S, G)
flag silently. The CPU port entry is now added more often than deleted
and stays forever.

Isn't that the same leak this patch sets out to remove? The mechanism
predates the patch. However, this comment and the "net: dsa: count the MDB
entries of user ports" commit in the series both say that the additions
and deletions pair up.

[ ... ]

> @@ -736,6 +740,14 @@ __br_mdb_choose_context(struct net_bridge *br,
>  	return brmctx;
>  }
>  
> +/* Switchdev is not told of a replace, so the result of its offload stands */
> +static void br_mdb_replace_pg_flags(struct net_bridge_port_group *pg,
> +				    unsigned char flags)
> +{
> +	pg->flags = flags | (pg->flags & (MDB_PG_FLAGS_OFFLOAD |
> +					  MDB_PG_FLAGS_OFFLOAD_FAILED));
> +}
> +

[Severity: Medium]
With this change a port group's switchdev addition goes out only once,
when the group is created. What happens if that one addition is dropped?

The RTM_NEWMDB case in br_switchdev_mdb_notify() gives up silently when a
GFP_ATOMIC allocation fails:

	case RTM_NEWMDB:
		complete_info = kmalloc_obj(*complete_info, GFP_ATOMIC);
		if (!complete_info)
			break;
		...
		if (switchdev_port_obj_add(pg->key.port->dev, &mdb.obj, NULL))
			kfree(complete_info);

switchdev_port_obj_add() can also return -ENOMEM if
switchdev_deferred_enqueue() cannot allocate its dfitem. Either way
br_switchdev_mdb_complete() never runs. pg->flags then gets neither
MDB_PG_FLAGS_OFFLOAD nor MDB_PG_FLAGS_OFFLOAD_FAILED.

Before this patch, several later events re-sent the addition through
br_mdb_notify(RTM_NEWMDB):

  - IGMPv3/MLDv2 changes
  - block/unblock
  - the group timer switching to INCLUDE
  - a netlink replace

They now use br_mdb_change_notify(), and br_mdb_replace_pg_flags() keeps
the empty offload bits. As a result the group is never offloaded while it
exists, and user space sees neither flag.

br_multicast_del_pg() still sends RTM_DELMDB unconditionally. CPU and DSA
ports are refcounted, and so are user ports after "net: dsa: count the
MDB entries of user ports". Could that unpaired deletion drop a reference
that belongs to another group with the same (MAC, VID)? That would remove
a hardware entry the other group still needs.

The host join path looks similar. br_switchdev_host_mdb_one() ignores the
return value of switchdev_port_obj_add(), but host leave always sends
RTM_DELMDB.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-mdb-pair-v2-0-fff1f724b311%40wizle.tech
