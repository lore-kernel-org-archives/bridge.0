Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632636;
	b=iddbIiKScva/mTklT+VpQ3eUg7FcU74VlHuaYg79drIdMTJOs1+ymvOa73cDMa8vBGb4
	 7ryDL4SdybOG86QYuUtD9OD3XICO7LjF5hlI+s3o9+VbsgcOb0QC0/vnj/bSTyw6eaBjT
	 iFrJbShcJRpMKN4NmPWn+Xrtw64sTOq05ol8f6u32EmkH2UMaoK4KgthbuTDcsmZ07UHr
	 WDoAsnw5/YDeZ+5UjZByu5cvQbQn0RauDgLMKC2erdBt+BxYj5kD0TmE0Ehkw9FHvN+Dg
	 9tDquI3ytEB5Jiann7q0MtkPi7stXuSQBeBDYf/iVLAlo2ixgcQyWFgNeBypOIt/1Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632636;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HPhCvCVSve9u9dqG2yU3344+dDUbpizrn3zAr8Fs7lQ=;
	b=VPU/0rAKcFK4UkTIdS+TWnIhjeAl3LyaXCpcXttG8pXekzFvyijU+5unRDsH9mqWWsyu
	 oNusJ8+93P5YwCujA1Qyoq22WwpcCIWoNWnPJm2jw3xkynT7YRqMGV9MYzFJjQp6M9uvd
	 /DM7lq0qJ5hpT8BDhV2wPOUL3f3mKxAtrgNAglmHcRpcz2M690WUF6s7E5AjKaESLvRZ+
	 KUxlnF43OfuCyQr6Qspa4yDZFx5zXH011Mn+R5+Ci6W7+gdqgTrtPSM6Q+el8nwufcVP1
	 tDPlZ7UBI3SNn0Aefplt6G4CH9WCgVZ7wr99qiis+tJtqGUIID/gjbu2kmI3o+EmLkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQec0bKZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655B8606A31F;
	Wed, 30 Dec 2026 12:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQec0bKZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD1F41F000DA;
	Wed, 30 Dec 2026 12:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632635;
	bh=HPhCvCVSve9u9dqG2yU3344+dDUbpizrn3zAr8Fs7lQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RQec0bKZnD8IcHsKNPnoZU6njNnSOdn8GO4EhehiN5wccEH71TTrX6yifTWdQQNag
	 lLhb7gKWRXlndHEp+CFeqoFZNH6JeLk/ZOlE0igBgHtV/Jt4AdSmdFv6DsS8Go78Po
	 FgjMOs/vLMvxArLQBt7DYN2zK/QXp8xnJjsN/wnkD3T54LXVuxIf7KsCB+SKvRBJ5q
	 23q6Zb6Bzmri9po+VenF6n0NyYPklaGFsWvgHCEJHGF8UES+KcTOrCHwAieeUMSmtF
	 WewEiCX+XMbzQozjDsSlpF5BOqVvfo2Txp5vZDitpeKsuFJw//qJVdLQHVqa8PngjN
	 FGkOkVpqieADw==
Subject:
 Re: [PATCH net] net: bridge: switchdev: continue MDB deletion replay on error
From: netdev-bot+sashiko@kernel.org
To: admin@wizle.tech
Cc: razor@blackwall.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org, bridge@lists.linux.dev,
 olteanv@gmail.com, andrew@lunn.ch, jensemil.schulzostergaard@microchip.com
Date: Wed, 30 Dec 2026 12:10:34 +0000
Message-ID: <179863263441.2435140.15027203093690365357@kernel.org>
In-Reply-To: <20261227-mdb-del-replay-v1-1-b24a991553da@wizle.tech>
References: <20261227-mdb-del-replay-v1-1-b24a991553da@wizle.tech>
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

Critical: 0 · High: 0 (2) · Medium: 1 (5) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] In br_switchdev_mdb_replay() (net/bridge/br_switchdev.c), an
  allocation failure while collecting deletions still abandons the rest…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ocelot_port_mdb_del() (drivers/net/ethernet/mscc/ocelot.c) leaves a…
- [High] This problem wasn't introduced by this patch, but
  ocelot_port_mdb_add() (drivers/net/ethernet/mscc/ocelot.c) frees a…
- [Medium] This problem wasn't introduced by this patch, but the sibling
  deletion replays called from nbp_switchdev_unsync_objs() still stop at…
- [Medium] This problem wasn't introduced by this patch, but DSA still
  stops at the first error while handling a single MDB deletion.
- [Medium] This problem wasn't introduced by this patch, but a failed
  offload does not remove the objects that were already added.
- [Medium] This problem wasn't introduced by this patch, but on unoffload
  a pending deferred SWITCHDEV_PORT_OBJ_ADD can be delivered after the…
- [Medium] This problem wasn't introduced by this patch, but a leaving
  port can get two deletions for one MDB addition.

--

net: bridge: switchdev: continue MDB deletion replay on error

This commit makes br_switchdev_mdb_replay() continue past failed deletions
when a port stops offloading the bridge, instead of stopping at the first
error. If an allocation fails while the deletions are being collected, the
ones collected so far are still delivered. The first error is returned at the
end, and additions still stop at the first error.

> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 10f3aea6a1f82..dafde15d301f4 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c

[ ... ]

> @@ -740,10 +740,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>  			err = br_switchdev_mdb_queue_one(&mdb_list, dev, action,
>  							 SWITCHDEV_OBJ_ID_HOST_MDB,
>  							 mp, br_dev);
> -			if (err) {
> -				spin_unlock_bh(&br->multicast_lock);
> -				goto out_free_mdb;
> -			}
> +			if (err)
> +				goto out_unlock;
>  		}
>  
>  		for (pp = &mp->ports; (p = mlock_dereference(*pp, br)) != NULL;
> @@ -754,23 +752,30 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>  			err = br_switchdev_mdb_queue_one(&mdb_list, dev, action,
>  							 SWITCHDEV_OBJ_ID_PORT_MDB,
>  							 mp, dev);
> -			if (err) {
> -				spin_unlock_bh(&br->multicast_lock);
> -				goto out_free_mdb;
> -			}
> +			if (err)
> +				goto out_unlock;

[Severity: Medium]
Can an allocation failure here still leave MDB entries behind in the driver
when adding is false?

br_switchdev_mdb_queue_one() in net/bridge/br_switchdev.c allocates each
entry with GFP_ATOMIC:

	pmdb = kmemdup(&mdb, sizeof(mdb), GFP_ATOMIC);
	if (!pmdb)
		return -ENOMEM;

If that fails during a deletion replay, both queueing sites in
br_switchdev_mdb_replay() jump to out_unlock. Every host join and port group
after that point in br->mdb_list is never queued, so the driver never gets a
deletion for it.

nbp_switchdev_unsync_objs() ignores the returned -ENOMEM and nothing retries.
On DSA, the references on the CPU port and DSA link entries for the skipped
groups would stay held as well.

That looks like the same leak the changelog describes:

	the driver keeps every entry after the failed one, and nobody deletes
	them later

The new comment also says "deliver as many of them as possible", but only the
entries collected before the first failed allocation are delivered.

Could the scan record the first error and continue for deletions? If not,
could the comment and changelog say that the remaining entries still leak?

>  		}
>  	}
>  
> +out_unlock:
>  	spin_unlock_bh(&br->multicast_lock);

[Severity: Medium]
This isn't a bug introduced by this patch, but can a pending deferred
SWITCHDEV_PORT_OBJ_ADD be delivered after the replayed deletion of the same
MDB entry?

br->mdb_list is updated immediately, while the driver event is queued with
SWITCHDEV_F_DEFER. br_switchdev_mdb_queue_one() only looks at the deferred
queue for additions:

	if (action == SWITCHDEV_PORT_OBJ_ADD &&
	    switchdev_port_obj_act_is_deferred(dev, action, &mdb.obj)) {

nbp_switchdev_unsync_objs() in net/bridge/br_switchdev.c then replays the
deletions first and flushes the deferred queue last:

nbp_switchdev_unsync_objs()
  br_switchdev_mdb_replay(adding=false)   <- driver sees the deletion
  switchdev_deferred_process()            <- driver sees the queued addition

If an addition is still queued when a port leaves a LAG that stays in the
bridge, the entry would remain installed on the leaving port with nothing
left to remove it. The same seems possible for an addition queued after
multicast_lock is dropped here and before the final flush.

On DSA, the late addition can also leave a CPU port or DSA link reference
that is never dropped. Continuing past the -ENOENT this can cause helps the
other entries, but not the affected one.

[Severity: Medium]
This is a pre-existing issue, but can the leaving port also get two deletions
for one MDB addition once multicast_lock is dropped in
br_switchdev_mdb_replay()?

A timer expiry or an IGMP/MLD leave could remove an already collected group
in that window:

br_switchdev_mdb_replay()
  collects the port group
  spin_unlock_bh(&br->multicast_lock)
                                  __br_multicast_del_pg()
                                    br_mdb_notify(RTM_DELMDB)
                                      queues a deferred deletion
  delivers the first deletion
switchdev_deferred_process()
  delivers the second deletion

For CPU and DSA ports, dsa_port_do_mdb_del() in net/dsa/switch.c keeps one
refcount per address, VID and database, with no record of which port owns
each reference:

	if (!refcount_dec_and_test(&a->refcount)) {

For example, suppose LAG member A and a separate bridge port C are on the
same switch and in the same group. A DSA link towards that switch then holds
two references.

Could two deletions for A remove that entry while C is still a member? This
would need the notifier chain to reach the switch with that DSA link before
another switch returns an error for the duplicate deletion.

>  
> +	/* A failed addition fails the replay. A deletion cannot be refused and
> +	 * is not retried, so deliver as many of them as possible.
> +	 */
> +	if (err && adding)
> +		goto out_free_mdb;
> +
>  	list_for_each_entry(obj, &mdb_list, list) {
> -		err = br_switchdev_mdb_replay_one(nb, dev,
> +		ret = br_switchdev_mdb_replay_one(nb, dev,
>  						  SWITCHDEV_OBJ_PORT_MDB(obj),
>  						  action, ctx, extack);

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens to the object
whose deletion failed on DSA?

DSA still stops at the first error while handling a single MDB deletion.
dsa_switch_host_mdb_del() in net/dsa/switch.c breaks out of its port loop:

	err = dsa_port_do_mdb_del(dp, info->mdb, info->db);
	if (err)
		break;

dsa_switch_event() then returns notifier_from_errno(err), which ends the raw
notifier chain in dsa_tree_notify() before later switches are notified.

dsa_port_bridge_host_mdb_del() in net/dsa/port.c also returns before
notifying any switch if dev_mc_del() fails:

	err = dev_mc_del(conduit, mdb->addr);
	if (err)
		return err;

The bridge now moves on to the next object. For the one that failed, are the
references on the ports and switches not yet visited ever dropped? The
changelog doesn't mention this limit.

> -		if (err == -EOPNOTSUPP)
> -			err = 0;
> -		if (err)
> -			goto out_free_mdb;
> +		if (!ret || ret == -EOPNOTSUPP)
> +			continue;
> +		if (!err)
> +			err = ret;

[Severity: High]
This is a pre-existing issue, but can continuing here make the ocelot driver
use a freed mc->pgid within a single replay?

ocelot_port_mdb_del() in drivers/net/ethernet/mscc/ocelot.c releases the old
PGID before it obtains the replacement:

	ocelot_pgid_free(ocelot, mc->pgid);
	mc->ports &= ~BIT(port);
	...
	/* We have a PGID with fewer ports now */
	pgid = ocelot_mdb_get_pgid(ocelot, mc);
	if (IS_ERR(pgid))
		return PTR_ERR(pgid);

If ports remain in mc->ports and ocelot_mdb_get_pgid() fails with -ENOMEM or
-ENOSPC, mc stays on ocelot->multicast with mc->pgid still pointing at the
released object. The next operation on the same MAC/VID calls
ocelot_pgid_free() on that stale pointer.

The bug was already reachable through a later add or delete, but the replay
used to stop at the failed deletion. It now goes on to the next one, which can
target the same MAC/VID:

  - several IP groups map to one multicast MAC
  - on felix, a HOST_MDB deletion on the CPU port can be followed by a
    PORT_MDB deletion for the same group

Could the driver obtain the new PGID before releasing the old one, or leave
mc in a consistent state on failure?

[Severity: High]
This isn't a bug introduced by this patch, but can the deletion replay also
walk over a freed entry in ocelot->multicast?

In ocelot_port_mdb_add() in drivers/net/ethernet/mscc/ocelot.c, mc is always
on ocelot->multicast by the time ocelot_mdb_get_pgid() is called. It was
either just added with list_add_tail() or found there. If
ocelot_mdb_get_pgid() then fails with -ENOSPC or -ENOMEM, mc is freed without
being unlinked:

	pgid = ocelot_mdb_get_pgid(ocelot, mc);
	if (IS_ERR(pgid)) {
		...
		devm_kfree(ocelot->dev, mc);
		return PTR_ERR(pgid);
	}

Every later MDB add or delete walks that list in ocelot_multicast_get() and
reads the freed entry. If the stale contents still match the MAC and VID,
ocelot_port_mdb_del() also modifies mc, puts mc->pgid and may free mc again.

Should there be a list_del(&mc->list) before the devm_kfree()?
ocelot_migrate_mc() has the same pattern.

> +		if (adding)
> +			break;

[Severity: Medium]
This is a pre-existing issue, but what removes the objects that were already
added when an addition fails here?

The changelog says:

	Stopping makes sense for additions, where the error fails the offload.

If one MDB addition fails in br_switchdev_mdb_replay(), for example because
the hardware table is full, the earlier ones have already reached the driver,
as have the VLANs replayed before them. br_switchdev_port_offload() in
net/bridge/br_switchdev.c then only does:

out_switchdev_del:
	nbp_switchdev_del(p);

No deletions are replayed. dsa_port_bridge_join() in net/dsa/port.c goes to
out_rollback_unbridge, which skips switchdev_bridge_port_unoffload():

	if (err)
		goto out_rollback_unbridge;

Are the references that the successful additions took on CPU ports and DSA
links ever dropped in this case? It looks like the same kind of leak as the
one being fixed for deletions.

>  	}
>  
>  out_free_mdb:

[Severity: Medium]
This isn't a bug introduced by this patch, but should the sibling deletion
replays called from nbp_switchdev_unsync_objs() get the same treatment?

In net/bridge/br_switchdev.c, br_switchdev_vlan_replay_group() returns on the
first failed VLAN deletion:

	err = br_switchdev_vlan_replay_one(nb, dev, &vlan, ctx,
					   action, extack);
	if (err)
		return err;

br_switchdev_vlan_replay() then skips every remaining VLAN group.

br_switchdev_fdb_replay() breaks out of the FDB walk in the same way:

	err = br_switchdev_fdb_replay_one(br, nb, fdb, action, ctx);
	if (err)
		break;

nbp_switchdev_unsync_objs() ignores both results, so the port leaves with the
remaining VLAN or FDB entries still installed. On DSA, the skipped VLAN
deletions also leave references held on the CPU port and DSA links.

The changelog's reasoning that "There is nothing to refuse in a deletion"
seems to apply to these two as well. Could they be fixed too, or could the
changelog explain why they are left out?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227-mdb-del-replay-v1-1-b24a991553da%40wizle.tech
