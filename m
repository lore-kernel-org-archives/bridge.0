Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568599;
	b=odWKwqx0MI+5gEC7e3bPxEXcNJNo2LeA7h7Tc8WUeb9KUY5m29oEk8WzIxTgjgasTFp0
	 xXuwgNgdKzBQqr63CQ6rp2SjU4Ab0OzEsR3CeQWg5M7cf3qdu2ghJdI4skG0KfJeV5iK8
	 0IyJOQxaygO96YqXHYdk5+TDfAIoOqnGKJwk/9l15ryRgZfUleal5Eo3NQyWtygMX9tY9
	 Bv26zkSGIVbbqujbKbaBLF1nK+LYVpF/Hpy2vADer6lYeWBnNdYa9mtOh6QRGeXzOwMGR
	 x4gbzym94Wwo6bhV5/1rqlz5+L2wMpPfPlj/RSly+RS45dWBG9A9ftsHjmjMuxxlbrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568599;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9Es+Fr0EOsmk78JKW8jMGfy4Uvj3IYZgb4y5xjNgjdk=;
	b=anRREDF2Tk0c8k30hEyvLOnCsOEYPviAbvS+rRIEiioCcnlrfbXqbDU2ljzUMF5P0rRk
	 N2Ou9CZ0psuikFYTQ7g1qdP8pX3cKkjwoiwXhrOETsvAzNBSWJfrfh2pxBoYbIU0jLO4/
	 iLdth5C0H6Tia8vTOcoAEQEFdlmldGCpyl9asnOohPnYVD5LAzSz5l3CKUFFm2iNR4QLi
	 idHwHKxfkYFSigv7S2fGh46PQUCOuT2+kJeZksjn6d/L9cYlA1Zgm3L/RXc/2RLpeawNV
	 oVZeRc3QMl6cU7g10hKBaM0YajyZa9ANQGI/7pTvauMbBswy9L62wqeVaujLdkWNTcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxMiCeNN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42215606A31D;
	Fri, 18 Dec 2026 04:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxMiCeNN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760701F000D9;
	Fri, 18 Dec 2026 04:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568599;
	bh=9Es+Fr0EOsmk78JKW8jMGfy4Uvj3IYZgb4y5xjNgjdk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GxMiCeNNPJlYXOTu5dvX1Zfx0Qgb1q9laOOEe629+47RNwTC+UsE2Mu3VADAKJFH5
	 G7buXqUUyc6mVJ5XJLliFnSb2xtnNXz13Njrc2FGBOpBv6+wW8kHcQT+tDX519j3Ru
	 b5p2/bXEtz+7j44RrDfg4RCbfoBesDxrP63tTN7W0hnTaKMP3QGSlsy9ZFc3A2hRdZ
	 +W/bY4RoCQ3yCLp0G1UO2BoS34LZeQq0BRcKlMRxHPfo2K77nw1Q63vuv29lZVga/c
	 b2Tba1WkG8e6aLAZwLdv2qftthSFHLqA/bzZxGeshS2zAxe5Bgu/Bu+bqK2vGOp2FP
	 y/rVXxmVgijgw==
Subject: Re: [PATCH net] net: bridge: switchdev: remove an FDB entry the user
 makes dynamic
From: netdev-bot+sashiko@kernel.org
To: admin@wizle.tech
Cc: razor@blackwall.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, jbrandeb@kernel.org, vladimir.oltean@nxp.com,
 bridge@lists.linux.dev, netdev@vger.kernel.org
Date: Fri, 18 Dec 2026 04:36:38 +0000
Message-ID: <179756859806.3147.6461187707098578954@kernel.org>
In-Reply-To: <20261215-br-fdb-dynamic-v1-1-ef29044e513f@wizle.tech>
References: <20261215-br-fdb-dynamic-v1-1-ef29044e513f@wizle.tech>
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

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Medium] Under concurrency the new delete notification does not close
  the bug.
- [Medium] fdb_add_entry() clears BR_FDB_OFFLOADED synchronously
  (br_fdb.c:1271) right after queuing the switchdev delete.

--

net: bridge: switchdev: remove an FDB entry the user makes dynamic

Since commit 927cdea5d209, switchdev is not notified of user-added
dynamic entries. This patch makes fdb_add_entry() send a switchdev
delete and clear BR_FDB_OFFLOADED before it turns an existing FDB entry
into one. Without that, the switch keeps a stale static entry after the
bridge entry becomes dynamic and ages out.

Link: https://github.com/openwrt/openwrt/pull/27135#discussion_r4816632623

> diff --git a/net/bridge/br_fdb.c b/net/bridge/br_fdb.c
> index b601245ad9239..d73478c6942d0 100644
> --- a/net/bridge/br_fdb.c
> +++ b/net/bridge/br_fdb.c
> @@ -1262,8 +1262,19 @@ static int fdb_add_entry(struct net_bridge *br, struct net_bridge_dst dst,
>  		if (flags & NLM_F_EXCL)
>  			return -EEXIST;
>  
> +		/* Switchdev is not notified of a dynamic entry added by the
> +		 * user, so remove what it holds before the entry becomes one.
> +		 */
> +		if (!(state & (NUD_PERMANENT | NUD_NOARP)) &&
> +		    !test_bit(BR_FDB_ADDED_BY_EXT_LEARN, &fdb->flags)) {

[Severity: High]
This covers the conversion when it goes through fdb_add_entry(). Can
the same transition still happen through the NTF_USE path?

A request such as "bridge fdb add $mac dev $port master use" takes this
branch in __br_fdb_add() and never reaches fdb_add_entry():

net/bridge/br_fdb.c:__br_fdb_add() {
    ...
	if (ndm->ndm_flags & NTF_USE) {
		...
		br_fdb_update(br, p, vlan, addr, BIT(BR_FDB_ADDED_BY_USER));
    ...
}

For an existing entry on the same port, __fdb_update() only sends
RTM_DELNEIGH inside the source != old_port branch. It then does this:

net/bridge/br_fdb.c:__fdb_update() {
    ...
	if (unlikely(test_bit(BR_FDB_ADDED_BY_USER, &flags))) {
		set_bit(BR_FDB_ADDED_BY_USER, &fdb->flags);
    ...
}

There is no delete notification and BR_FDB_OFFLOADED is not cleared.

If the entry was bridge-learned (not static, not ext-learned), it now
matches the filter in br_switchdev_fdb_notify():

	if (test_bit(BR_FDB_ADDED_BY_USER, &fdb->flags) &&
	    !test_bit(BR_FDB_STATIC, &fdb->flags) &&
	    !test_bit(BR_FDB_ADDED_BY_EXT_LEARN, &fdb->flags))
		return;

So the delete sent at ageout through
br_fdb_cleanup()->fdb_delete()->fdb_notify(RTM_DELNEIGH) is dropped too.

Switchdev does hold such learned entries. dsa_user_fdb_event() installs
bridge-learned entries on foreign bridge ports as host addresses when
ds->assisted_learning_on_cpu_port is set. In-tree drivers that set it
include mt7530, rtl8365mb, felix, sja1105, motorcomm and mxl862xx.

In that case, is the host FDB entry and its DSA refcount ever released?
It also looks like BR_FDB_OFFLOADED stays set on the bridge entry.

Should __fdb_update() do the same delete and offloaded clear when
BR_FDB_ADDED_BY_USER is newly set on a non-static, non-ext-learned
entry, perhaps through a helper shared with fdb_add_entry()?

> +			br_switchdev_fdb_notify(br, fdb, RTM_DELNEIGH);

[Severity: Medium]
Is there a window here where a concurrent roam can add the entry back to
the hardware?

fdb_add_entry() runs under br->hash_lock and sends this delete while
BR_FDB_STATIC is still set. STATIC is only cleared later, in the
fdb_to_nud() block.

The datapath path br_handle_frame_finish()->br_fdb_update()->
__fdb_update() runs under RCU only, without hash_lock, and can roam a
static, non-sticky entry. One possible interleaving:

CPU0 (fdb_add_entry, "replace ... master dynamic")
  br_switchdev_fdb_notify(br, fdb, RTM_DELNEIGH)  /* delete on port A */

CPU1 (__fdb_update, frame with the same source MAC on port B)
  br_switchdev_fdb_notify(br, fdb, RTM_DELNEIGH)
  br_fdb_dst_write(fdb, dst)                      /* now port B */
  fdb_notify(br, fdb, RTM_NEWNEIGH, true)         /* add on port B,
                                                     STATIC still set */

CPU0
  fdb_update_dst()                                /* writes port A back */
  clear_bit(BR_FDB_STATIC, &fdb->flags)

After this, switchdev holds a static entry on port B. The bridge has a
user-added dynamic entry on port A, and br_switchdev_fdb_notify()
filters every later notification for it, including the delete at
ageout.

Isn't that the same stale hardware entry the commit message describes?

> +			if (test_and_clear_bit(BR_FDB_OFFLOADED, &fdb->flags))
> +				modified = true;

[Severity: Medium]
Can a late offload acknowledgement set BR_FDB_OFFLOADED again after this
clear?

Drivers acknowledge an add asynchronously and never acknowledge a
delete. In DSA, the add work in dsa_user_switchdev_event_work() programs
the switch and then calls dsa_fdb_offload_notify(), which reports
offloaded = true. The SWITCHDEV_FDB_DEL_TO_DEVICE case never reports
offloaded = false.

An add for the same {mac, vid} can still be queued when "replace ...
master dynamic" runs, for example right after "replace ... master
static" or after a roam. When that add work completes,
br_fdb_offloaded_set() does:

	fdb = br_fdb_find(br, addr, vid);
	if (fdb && offloaded != test_bit(BR_FDB_OFFLOADED, &fdb->flags))
		change_bit(BR_FDB_OFFLOADED, &fdb->flags);

It does not check that the entry is now user-added dynamic, which
switchdev is no longer notified about. The queued delete then removes
the address from hardware.

Would the bridge entry then be reported with NTF_OFFLOADED while the
switch no longer holds it? Nothing would correct the flag later. That
would contradict this part of the commit message:

  after the replace with "master dynamic", the switch no longer holds
  the address, and the bridge entry is not reported as offloaded.

> +		}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-br-fdb-dynamic-v1-1-ef29044e513f%40wizle.tech
