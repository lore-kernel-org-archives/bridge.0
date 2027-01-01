Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779669;
	b=VDGG8lFgK4x7Iq73jomamDzEiUkBwixq9BDJrndT5PHJ1Wi0hgJpNd0O0oIb7cKz6u8W
	 y+k8+JWFS8/wCrHh90zvq1iFiZX2gT3oquUBFnBxCjN17EmTBn6rBn4KarCtRtOgNuZ3O
	 UYJzIJdAbuFb7cz3qZisOcQYUuo1tSbS89L3rW74oWssv717IwHb/OsfvSdP2hv4DZ6jF
	 XounI0NVJsTOJZyWG/yHprIzeKfXxGVZDCFd/b2Z9ojkCnN84i00vy69iyhx9T7C3gBfJ
	 YJwK5zDHNTfvrwbn8veU9HDI2J7ADyUVSULLvIcCecKoNFfaBeSXISw/nWVfxm72E+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779669;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zXAF8BcJ99If+6kmcvAmLyDWfyJClJ3hMLBQBCcmyCs=;
	b=lWLiGTrOhup9pDuN33RBeqvFfqkqxAF5y+4ZIlY9i2WBZYGHuuuV9RykayUuxBpujKMe
	 D7UmptrK7Vjj4v74Vw46qvlFNA9wO5Ykdd7qEMZnKtcnK5XkAyFKWLSDovhdTxqa4ZmkP
	 /qte0oSTvViV7rmWA71VEq2ckBDka0OKuU9Sjo4FEx76CPjW1b5ujty9qM7eYE5HUIEmp
	 3Bi8NrSViD/ExrgjQ6z1mWSZ5e4l/j24hc4Tn3P4QHeU0Hllb32tEgst0YmVP2iXP9KsG
	 kM5y+Y2TjSKUNwBYNbCu+Oo0h8VVaqIwZZnP4OnTl2EJngBcXa4fbgnpeZ3FlWBphEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZc07B1x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003F5606A68E;
	Fri,  1 Jan 2027 05:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZc07B1x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86DA81F000C4;
	Fri,  1 Jan 2027 05:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779668;
	bh=zXAF8BcJ99If+6kmcvAmLyDWfyJClJ3hMLBQBCcmyCs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iZc07B1xu7MoaOHTr0uc83rQDBn9scDvq+FbmU/ox39t1fUuGsYNNNjwsLVCFa7Zn
	 RW3O24aZ6nmZoSyZDaQpQc3r3Hx9RsbKovm9/s2+FIaeU6UelmZrUU8hDIKQ+5WnpL
	 rPt9U4cgMDWXWq5RyS77Jl7A5YYRF1KAAgnL/3wF+cYNz5w9MCLcgX+YlQ0gnSz+xz
	 Ie9ZurkPV/3fpymNQ6yWnDUyCp3nAAV5zreS5d4QmzJR0lO/odk7URsH/B6UsZSuF8
	 HBDAhGLmqEACaR+h60Jw7M0cfpU09BUEpfsnkY3pf4yVJojtZ4EQ8jSHg4+kePm+Xd
	 fWKBj9MqE1JtA==
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for
 Ethernet devices
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, razor@blackwall.org, idosch@nvidia.com,
 jv@jvosburgh.net, hangbin.liu@linux.dev, shmulik.ladkani@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 bridge@lists.linux.dev, bpf@vger.kernel.org, stable@vger.kernel.org
Date: Fri, 01 Jan 2027 05:01:07 +0000
Message-ID: <179877966710.2435140.8325271687328164261@kernel.org>
In-Reply-To: <20261229140106.657-1-sbfmt06@gmail.com>
References: <20261229140106.657-1-sbfmt06@gmail.com>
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

Critical: 0 · High: 3 · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The fix does not cover bpf_redirect_peer(), so the same out-of-
  bounds MAC write stays reachable.
- [High] The same out-of-bounds MAC write is reachable without
  act_mirred, through `act_vlan pop_eth` on the ingress of a bridge port…
- [High] The guard in tcf_mirred_to_dev() uses the target's current
  dev->type == ARPHRD_ETHER to decide whether its rx_handler needs an…
- [Medium] The new check in tcf_mirred_to_dev() (net/sched/act_mirred.c)
  tests only the distance between mac_header and data, not whether the…
- [Medium] tcf_mirred_add_eth_header() (net/sched/act_mirred.c) ignores
  skb metadata.
- [Medium] For egress-to-ingress redirects, tcf_mirred_to_dev() checks
  dev->type when the packet is queued, but the rx_handler is looked up…
- [Medium] net/sched: act_mirred: cold dev->type cacheline load on
  want_ingress fast path
- [Low] The patch changes generic XDP processing for ingress mirrors, and
  the commit message does not say so.

--

net/sched: act_mirred: add an Ethernet header for Ethernet devices

This commit makes act_mirred add an Ethernet header with zero addresses when
a packet without a link layer header is sent to the ingress of an Ethernet
device. It is meant to stop the bridge ebtables targets and
bond_handle_frame() from writing a MAC address past a short payload into
struct skb_shared_info.

> diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
> index 657dbc86c31e2..01b8f0872e3b5 100644
> --- a/net/sched/act_mirred.c
> +++ b/net/sched/act_mirred.c

[ ... ]

> @@ -251,6 +252,25 @@ tcf_mirred_forward(bool at_ingress, bool want_ingress, struct sk_buff *skb)
>  	return err;
>  }
>  
> +/* Give a packet from a device without link layer header an empty one */
> +static int tcf_mirred_add_eth_header(struct sk_buff *skb)
> +{
> +	struct ethhdr *eth;
> +	int err;
> +
> +	err = skb_cow_head(skb, ETH_HLEN);
> +	if (err)
> +		return err;
> +
> +	eth = __skb_push(skb, ETH_HLEN);
> +	eth_zero_addr(eth->h_dest);
> +	eth_zero_addr(eth->h_source);
> +	eth->h_proto = skb->protocol;
> +	skb_reset_mac_header(skb);

[Severity: Medium]
What happens to skb metadata in tcf_mirred_add_eth_header()?

The metadata is the meta_len bytes that end at skb_mac_header(). The helper
writes 14 bytes in front of skb->data and moves mac_header back, but it
neither moves the metadata nor clears skb_shinfo(skb)->meta_len.

The new header then overwrites the last min(14, meta_len) bytes of the
metadata, and the metadata window ends up 14 bytes further down in the
headroom.

One sequence that seems to reach this:

  - an XDP program on an Ethernet device sets metadata
  - act_vlan pop_eth on its TC ingress leaves mac_header == data
  - an act_bpf program updates the metadata
  - act_mirred redirects to the ingress of another Ethernet device

A TC BPF program on the target would then get the shifted window through
bpf_compute_data_pointers(). Before this patch, the redirect left the window
unchanged.

The kernel-doc of pskb_expand_head() says to call skb_postpush_data_move()
before writing to the pushed area, and __bpf_skb_change_head() in
net/core/filter.c does that for the same kind of push:

		__skb_push(skb, head_room);
		skb_postpush_data_move(skb, head_room, 0);
		memset(skb->data, 0, head_room);
		skb_reset_mac_header(skb);

Should this helper do the same, or call skb_metadata_clear()? Clearing looks
safer when mac_header != data, because skb_data_move() would warn there.

> +	__skb_pull(skb, ETH_HLEN);
> +	return 0;
> +}
> +
>  static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
>  			     struct net_device *dev,
>  			     const bool m_mac_header_xmit, int m_eaction,
> @@ -316,6 +336,15 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
>  		}
>  	}
>  
> +	/* Receive handlers of Ethernet devices rely on the Ethernet header */
> +	if (want_ingress && dev->type == ARPHRD_ETHER &&

[Severity: Medium]
Could the two checks in this condition be swapped, so that dev->type is
only read for packets that lack an Ethernet header?

Before this patch, the want_ingress path in tcf_mirred_to_dev() read
dev->flags and dev->state for each packet, which are both in the
net_device_read_txrx cacheline group, but not dev->type. The type is
only looked at when the action is configured, and the result is cached
in m->tcfm_mac_header_xmit.

Now dev->type is loaded for every packet that is redirected or mirrored
to ingress. It is outside of the fast path cacheline groups in struct
net_device, and only a few bytes in front of dev->stats:

	unsigned short		type;
	unsigned char		min_header_len;
	unsigned char		name_assign_type;

	int			group;

	struct net_device_stats	stats; /* not used by modern drivers */

This can be an extra cache miss per packet. With a driver that still
updates dev->stats, the line may also bounce between CPUs.

The length check only needs skb_to_send->data, head and mac_header. The
same function has just used data, head and the adjacent network_header
for at_nh, so these should already be in the cache. For the common
Ethernet to Ethernet case the length check is false, and with it first
dev->type would not be read at all:

	if (want_ingress &&
	    skb_to_send->data - skb_mac_header(skb_to_send) < ETH_HLEN &&
	    dev->type == ARPHRD_ETHER &&
	    tcf_mirred_add_eth_header(skb_to_send)) {

Neither check has side effects, so the result is the same. This is a
performance concern only. It comes from reading the source and the
structure layout, and was not measured.

[Severity: High]
Can dev->type in tcf_mirred_to_dev() disagree with the rx_handler that is
registered on the target?

A tap device can be enslaved to a balance-alb bond while it is ARPHRD_ETHER,
then set down and changed to a type such as ARPHRD_NONE with TUNSETLINK.
bond_slave_netdev_event() in drivers/net/bonding/bond_main.c refuses this
only in 802.3ad mode:

	case NETDEV_PRE_TYPE_CHANGE:
		if (BOND_MODE(bond) == BOND_MODE_8023AD)
			return NOTIFY_BAD;
		break;

bond_handle_frame() stays registered on the tap, and the bond itself remains
an Ethernet bridge port.

If the tap is set up again and act_mirred redirects a short L3 packet to its
ingress, this condition is false and no header is added. bond_handle_frame()
then runs with mac_header == data:

		if (unlikely(skb_cow_head(skb,
					  skb->data - skb_mac_header(skb)))) {
		...
		bond_hw_addr_copy(eth_hdr(skb)->h_dest, bond->dev->dev_addr,
				  bond->dev->addr_len);

Would this still write the MAC address into struct skb_shared_info when the
payload ends at skb->end, as in the changelog? This comes from reading the
source and was not run.

[Severity: Medium]
Is the dev->type check still valid when the packet is delivered in the
egress to ingress case?

There, tcf_mirred_forward() calls netif_rx(), so tcf_mirred_to_dev() checks
the type at queue time, but the rx_handler is looked up later from
process_backlog(), in a separate RCU read-side section:

  tcf_mirred_to_dev(bond0)
    bond0->type is not ARPHRD_ETHER, no header added
    netif_rx()

  the non-Ethernet slave of bond0 is released
  an Ethernet slave is added, bond_ether_setup() changes bond0->type
  br_add_if() registers the bridge rx_handler on bond0

  process_backlog()
    __netif_receive_skb()
      br_handle_frame() sees a packet without an Ethernet header

An ebtables snat rule could then write past the payload.

The packet has to stay in the backlog across several RTNL operations, and it
was not shown that such a delay occurs in practice. Is there something that
drains the backlog in between and rules this out?

[Severity: Low]
Is the change for generic XDP on ingress mirrors intended?

This condition in tcf_mirred_to_dev() applies to mirrors as well as
redirects, but only the redirect branch calls skb_set_redirected().
netif_receive_generic_xdp() in net/core/dev.c has these two checks:

	if (skb_is_redirected(skb))
		return XDP_PASS;

	/* XDP is Ethernet only, skip skbs without an Ethernet header. */
	if (skb->data - skb_mac_header(skb) != ETH_HLEN)
		return XDP_PASS;

A packet mirrored from an L3 device used to be skipped by the second check.
With the added header it passes both, so a generic XDP program on the
Ethernet target now runs on it and sees an all-zero Ethernet header.

This matches what already happens for mirrors from Ethernet devices, but
could the changelog mention it?

> +	    skb_to_send->data - skb_mac_header(skb_to_send) < ETH_HLEN &&

[Severity: Medium]
Does this length check in tcf_mirred_to_dev() recognize ipgre tunnels that
use ipgre_header_ops?

These are tunnels with no remote address that are not collect_md, or with a
multicast remote and CONFIG_NET_IPGRE_BROADCAST. For them, __ipgre_rcv() in
net/ipv4/ip_gre.c leaves mac_header at the outer IPv4 header:

		if (tunnel->dev->header_ops == &ipgre_header_ops)
			skb_pop_mac_header(skb);
		else
			skb_reset_mac_header(skb);

The distance from mac_header to data is then at least 24 bytes, so no
Ethernet header is added and the target parses the outer IPv4 header as
Ethernet.

If the target is a bridge port, the is_valid_ether_addr() check in
br_handle_frame() normally accepts the bytes it takes for h_source (frag_off,
ttl, protocol and checksum). The bridge can then learn a bogus address and
flood the packet with a garbage Ethernet header.

There is no out-of-bounds write in this case, and the forwarding is the same
as before the patch. Could the check also look at the type of the source
device, for example with dev_is_mac_header_xmit()?

> +	    tcf_mirred_add_eth_header(skb_to_send)) {
> +		if (skb_to_send != skb)
> +			kfree_skb(skb_to_send);
> +		goto err_cant_do;
> +	}
> +

[Severity: High]
The v2 notes say:

  "Dropping these packets in the bridge or in bonding is not needed with this
  patch."

Is that right for act_vlan pop_eth on the ingress of the port itself? That
path never reaches tcf_mirred_to_dev().

tcf_vlan_act() in net/sched/act_vlan.c calls skb_eth_pop(), which leaves
mac_header at the start of the payload:

	skb_pull_rcsum(skb, ETH_HLEN);
	skb_reset_mac_header(skb);
	skb_reset_mac_len(skb);

If the action returns ok or pipe, the packet continues to the rx_handler of
the same device:

  __netif_receive_skb_core()
    sch_handle_ingress()
      tcf_vlan_act()
        skb_eth_pop()
    br_handle_frame() or bond_handle_frame()

With an ebtables snat rule on a bridge port, ebt_snat_tg() in
net/bridge/netfilter/ebt_snat.c then does:

	if (skb_ensure_writable(skb, 0))
		return EBT_DROP;

	ether_addr_copy(eth_hdr(skb)->h_source, info->mac);

ebt_dnat_tg() has the same kind of write. So does bond_handle_frame() for a
balance-alb slave whose bond is a bridge port.

For a frame with a payload of a few bytes that ends at skb->end, can this
write into struct skb_shared_info in the same way as the reported crash? It
needs only tc, bridge, bonding and ebtables configuration, and no BPF. This
was derived from the source and not run.

Would a check in the receive handlers, or in the common path before the
rx_handler is called, cover this as well?

[Severity: High]
The v2 notes also say that fixing this in act_mirred covers all receive
handlers. Does that include packets moved by bpf_redirect_peer()?

In skb_do_redirect() in net/core/filter.c, the BPF_F_PEER branch without
BPF_F_EGRESS has no check for a link layer header:

		skb_scrub_packet(skb, false);
		if (flags & BPF_F_EGRESS)
			return __bpf_redirect(skb, dev, 0);
		if (unlikely(!skb_at_tc_ingress(skb)))
			goto out_drop;
		skb->dev = dev;
		dev_sw_netstats_rx_add(dev, skb->len);
		return -EAGAIN;

If a program on the TC ingress of an L3 tunnel redirects to a veth peer this
way, __netif_receive_skb_core() goes to another_round and runs the peer's
rx_handler with mac_header still at the start of the payload.

If the peer is a bridge port with an ebtables snat rule, or a balance-alb
slave whose bond is a bridge port, can ebt_snat_tg() or bond_handle_frame()
still write a MAC address over a missing Ethernet header?

This needs the privilege to load and attach a tc BPF program, so it is
narrower than the act_mirred case. It was also derived from the source and
not run.

>  	skb_to_send->skb_iif = skb->dev->ifindex;
>  	skb_to_send->dev = dev;
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229140106.657-1-sbfmt06%40gmail.com
