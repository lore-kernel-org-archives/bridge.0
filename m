Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987875;
	b=NdIc3GHmIzeXuxsvaJOz6hhf+KcSAJ3L2m3pwWaW+kaLBPphqunieK3DJoFvM6PjU1Ep
	 HcFDMDl5ogk8cktelcErnZYy8L87sAsduLJ6rhcAHzAsrANF5OOMTUo7mzCRenD14Ra4V
	 5lEtq89vq0kLjnkmB2P2md+JxrScXKa4ZRdlBMGzUNTZSdFLUaRSMYs/AplJm1aELGsWt
	 JbNfANwJhQRkU+3Ynjy0WXp0d+LTgqAodB8IBtj0+ODykvr3H4LIKDx4rSMCcvPkmPBwk
	 qcYoIwCo90Gz8nd06A+Oz/Uu71+9qk06ovuE+v6b9LUV/JjSACPq0uCLkR/TRdTVyQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987875;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QS3Qc2vL5sJS9HhB85oAQqCMYaRWTIkTPshsETUy4kg=;
	b=o4Pz9N78CnJomgzc/8FhUndHfv/npOVGxKEugko+mnAjKbDCWD7QIaIu+YMn9xbg37mT
	 /enj5hqM/ZCMwwgEWHE2GL08/QZ3VXSsvhmiOu56VciOUsgShsxPYzfzmI2fohUqvqJhJ
	 HPRIDThkMpgaEUs9kw2iPb4sowVdSL5hy/FpttwIr4j80wVReKEVcXiOMxmRYK+IzAKgI
	 hmSUZvdisVXuMHzRNXBb5UzqCiOKYHPIyzUYaE0pl/OvbbwWYmzh+ff9hHBCOEjGGRF0O
	 wRDkdLLI6yjs5I2eqYqkQnY6aLu3HFlqha9TQP+20LFhZPTmnpUKO9suqqH27syWdTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFjgfg7W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9219606A32D;
	Fri, 11 Dec 2026 11:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFjgfg7W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3A91F0093B;
	Fri, 11 Dec 2026 11:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987875;
	bh=QS3Qc2vL5sJS9HhB85oAQqCMYaRWTIkTPshsETUy4kg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hFjgfg7WjsSYex2zUwkafXvPrp2NyxfdUNL26Ag7EUKYQtrQhFJLI5oxVDT+qbaud
	 aXhDUJ4Y52FuihCJLEo9/dQscn9uTCjUsbFDw61ga5Fa1c7lfE1KKH4fBp7g/gc9g/
	 z4oYxhhRLLjf5B9ZfpZsQY7NJv61lRTqU72PLBH0Ges+4YWnlhbfpsdDvcvUBUotXf
	 Ojn464clcPho2k1+9CHEcU1KjiqiM9WYLbNrplTVcHCbcmZubrZu2DTGwKlbaeD9p/
	 dYsjhXh7X+fGgOzx9MD3AoHmMdJcCKxUIK0mI9OxiLtGHjbiKPL0EgYwZtB0a4QyXx
	 73dXe5L5S72SQ==
Subject: Re: [PATCH net-next 3/4] net: bridge: switchdev: process deferred
 events before deletion replay
From: netdev-bot+sashiko@kernel.org
To: admin@wizle.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, razor@blackwall.org,
 idosch@nvidia.com, andrew@lunn.ch, olteanv@gmail.com, willemb@google.com,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 jensemil.schulzostergaard@microchip.com, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org
Date: Fri, 11 Dec 2026 11:17:54 +0000
Message-ID: <179698787413.3148.11815585598331860034@kernel.org>
In-Reply-To: <20261208-mdb-pair-v1-3-eb19e70f21de@wizle.tech>
References: <20261208-mdb-pair-v1-3-eb19e70f21de@wizle.tech>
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

- [High] This patch moves switchdev_deferred_process() to the start of
  nbp_switchdev_unsync_objs() and drops the trailing flush.
- [Medium] net: bridge: unpaired MDB DEL replay when ADD is still
  deferred
- [Low] The commit fixes a user-visible bug: a stale MDB entry stays on a
  port that leaves a LAG while the LAG stays in the bridge.

--

net: bridge: switchdev: process deferred events before deletion replay

This commit moves switchdev_deferred_process() in
nbp_switchdev_unsync_objs() so that it runs before the FDB, MDB and VLAN
deletion replays instead of after them. The goal is to stop a pending MDB
addition from reaching a port after its replayed deletion when the port
leaves a LAG that stays in the bridge.

> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index b9f653173a023..5d40d938699fc 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c
> @@ -819,21 +819,22 @@ static void nbp_switchdev_unsync_objs(struct net_bridge_port *p,
>  	struct net_device *br_dev = p->br->dev;
>  	struct net_device *dev = p->dev;
>  
> +	/* Make sure that the device leaving this bridge has seen all
> +	 * relevant events before it is disassociated, and before the
> +	 * deletions below, which a pending addition must not follow. In
> +	 * the normal case, when the device is directly attached to the
> +	 * bridge, this is covered by del_nbp(). If the association was
> +	 * indirect however, e.g. via a team or bond, and the device is
> +	 * leaving that intermediate device, then the bridge port remains
> +	 * in place.
> +	 */
> +	switchdev_deferred_process();
> +
>  	br_switchdev_fdb_replay(br_dev, ctx, false, atomic_nb);
>  
>  	br_switchdev_mdb_replay(br_dev, dev, ctx, false, blocking_nb, NULL);
>  
>  	br_switchdev_vlan_replay(br_dev, ctx, false, blocking_nb, NULL);

[Severity: Medium]
The window that opens after switchdev_deferred_process() returns can
also let in an addition, not only a deletion. Can the departing port
then receive an MDB deletion for an entry it was never given?

Between the flush and the point where br_switchdev_mdb_replay() takes
br->multicast_lock, an IGMP/MLD report handled in softirq can run
without RTNL:

__br_multicast_add_group()
  br_mdb_notify(brmctx->br->dev, mp, p, RTM_NEWMDB)
    br_switchdev_mdb_notify()
      switchdev_port_obj_add(pg->key.port->dev, &mdb.obj, NULL)
        switchdev_deferred_enqueue()

br_multicast_host_join() does the same for a host-joined group. In
both cases the new entry is visible on br->mdb_list right away, under
br->multicast_lock. The SWITCHDEV_PORT_OBJ_ADD waits in the
deferred queue until switchdev_deferred_process_work() can take RTNL.

br_switchdev_mdb_replay() then finds that entry and calls
br_switchdev_mdb_queue_one() with SWITCHDEV_PORT_OBJ_DEL. That
function only consults switchdev_port_obj_act_is_deferred() when the
action is SWITCHDEV_PORT_OBJ_ADD. The deletion is therefore replayed
even though the matching addition has not been delivered yet.

Before this patch, the trailing flush delivered that addition after
the replayed deletion. That is the stale entry the commit message
describes. Now only switchdev_deferred_process_work() delivers the
addition, after the port has been unlinked from the LAG, so it no
longer reaches the port. The port is left with one deletion and no
addition.

For DSA this is not harmless. dsa_port_do_mdb_del() on the shared CPU
and DSA ports decrements a->refcount. At that point the refcount only
counts other ports, bridges or IP groups mapping to the same MAC and
VID, and the hardware entry is removed when it reaches zero. For a
host-joined group, dsa_port_bridge_host_mdb_del() also calls
dev_mc_del() on the conduit without a matching dev_mc_add().
Multicast forwarding for ports that are not leaving can break. The
later patch in this series that counts user port MDB entries does not
change this for the shared ports.

Should the deletion replay also skip entries whose addition is still
pending? That would mean checking switchdev_port_obj_act_is_deferred()
for SWITCHDEV_PORT_OBJ_ADD when the action is SWITCHDEV_PORT_OBJ_DEL.
Or can the window between the flush and the MDB scan be closed some
other way, so that neither this ordering nor the pending deletion case
can occur?

[Severity: High]

Moving the flush ahead of the replays and dropping the trailing one opens
a different interleaving. Can that one still leave a stale MDB entry on the
port?

After switchdev_deferred_process() returns with an empty queue, a window
stays open. It covers the br_switchdev_fdb_replay() RCU walk and closes
when br_switchdev_mdb_replay() takes br->multicast_lock. Multicast snooping
can run in that window without RTNL. One example is
br_multicast_port_group_expired() in timer context:

br_multicast_port_group_expired()
  spin_lock(&br->multicast_lock)
  br_multicast_find_del_pg()
    br_multicast_del_pg()
      __br_multicast_del_pg()
        br_mdb_notify(br->dev, mp, pg, RTM_DELMDB)
          br_switchdev_mdb_notify()
            switchdev_port_obj_del(pg->key.port->dev, &mdb.obj)
              switchdev_deferred_enqueue()

An IGMP/MLD leave in softirq, or a host-joined group expiring, takes a
similar path. In each case the deferred deletion is queued with dev set to
the LAG device.

When br_switchdev_mdb_replay() scans mdb_list, the port group is already
gone. No deletion is replayed to the departing port.

With the trailing flush gone, only switchdev_deferred_process_work()
delivers the queued deletion:

static void switchdev_deferred_process_work(struct work_struct *work)
{
	rtnl_lock();
	switchdev_deferred_process();
	rtnl_unlock();
}

This can only run after the bond/team release drops RTNL. By then the port
has been unlinked from the LAG. __switchdev_handle_port_obj_del() walks the
LAG's lower devices and no longer reaches the port, so the hardware MDB
entry is never removed.

Later in the series, "net: dsa: count the MDB entries of user ports" makes
this worse: the dsa_mac_addr would also stay on dp->mdbs. A later addition
of the same MAC/VID would then only bump the refcount, and its deletion
would never reach the driver.

Before this patch, a deletion queued at any point before the scan was
delivered by the trailing flush. At that time the port was still a lower
device of the LAG.

Is a single flush enough here? It fixes the case of a pending addition
arriving after the replayed deletion. It breaks the case of a pending
deletion for an entry that is already gone from mdb_list.

Keeping both flushes would not cover both cases either. An addition queued
between the first flush and the scan would again be delivered after the
replayed deletion.

The commit message says:

    The replays do not queue any themselves.

That is true, but can't concurrent snooping still queue events while the
replays run?

> -
> -	/* Make sure that the device leaving this bridge has seen all
> -	 * relevant events before it is disassociated. In the normal
> -	 * case, when the device is directly attached to the bridge,
> -	 * this is covered by del_nbp(). If the association was indirect
> -	 * however, e.g. via a team or bond, and the device is leaving
> -	 * that intermediate device, then the bridge port remains in
> -	 * place.
> -	 */
> -	switchdev_deferred_process();
>  }

[Severity: Low]

Commit f7a70d650b0b ("net: bridge: switchdev: Ensure deferred event
delivery on unoffload") added the trailing switchdev_deferred_process()
that this patch removes. That commit is what made a pending MDB addition
reach the port after the replayed deletion.

Before f7a70d650b0b, only switchdev_deferred_process_work() delivered the
pending addition, after the port had left the LAG, so the addition no
longer reached the port.

f7a70d650b0b has its own Fixes: tag, so it has probably been backported to
stable. Should this patch carry the following tag so the correction
follows it?

Fixes: f7a70d650b0b ("net: bridge: switchdev: Ensure deferred event delivery on unoffload")

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-mdb-pair-v1-0-eb19e70f21de%40wizle.tech
