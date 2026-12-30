Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631713;
	b=IKsKb9nSR4apIvKE/SOKfDJFSvuAQqWy6D8Kb7FRMbaraBwK0jw6MCdYkQlRSrftqPBo
	 pautqZgleQKgvObmnwOtdrE76/9rP9/2bUCXLqCGAMK6P2aI/KwaaxSp441rMBn8DG0Xx
	 qkZX8/Glh9y+6buqi94ITfmL1s3ROK/1oMJ06k4WtKXphLFxnGetGoTwJIgeFWZwSyRUG
	 EAT1uwEfvRhKdAVScDFaYIcA49IlUfdmzjmnK8RCor4SN7M8IeCScrEGvgoMLeYNYjmgx
	 4OwpcJUL08cunyKQbBtAHAUYC72l8pM+FQX2/Sz0ITtZ0xKw8RqbkUUXe7RthKmQGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631713;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JhW5KrO18UNrENDOgi+0xP4bhQaX5ntIfKwlIuU6uUY=;
	b=aaU3dyz2d8LeyPhwm2B3UUz8nOHnHlfshrzg8kFRmXFbsB8/8VkRUoawgcXONq7WMyTH
	 llEQ0xUmNlsHvuj4N/9oS4tWbZt1IWlyiQgwFJjSjhHOoNoc62gLXNOMZlAXT7P0D9/Vh
	 ukECDrWrD5DObguP6jDS9tf3hjHNoN11VCVenaiBKe9u4aX3jl83R+wKu3qbT1wXc8I35
	 K8KHCl0+VdH0QnBAae+36wKBdYVDT21c/0k9NFluwcEREjpIS4gYlRenHR/bqrcyiLkbs
	 LBlJBmGgNps0bWMDRry0zkvWldRlYVU/r2lpDK56AG3aKHCmQ51eLuV06A9DnDo6POQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZicmR/CE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B044E606A31F;
	Wed, 30 Dec 2026 11:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZicmR/CE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EAE31F000D9;
	Wed, 30 Dec 2026 11:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798631713;
	bh=JhW5KrO18UNrENDOgi+0xP4bhQaX5ntIfKwlIuU6uUY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZicmR/CEf3I05T7dpSuH7+wP06BPGYS6AuckMMqQ+0GDHIhYdEN4Ym43nFKM31e48
	 zp+Z16l306cXwEovZu8HV0rl3M9Ds/DMGAhdbC+yIYivhI0MXQmFzq0L0mPPFAvP4p
	 b1k9ahJgu3nQf5QsPbMA1jtZMCXUe0UGstzyGOX05m/NKFTOsu8DXQQvIxlyrGIyyD
	 O5zDEX8Hb8E9L3kZo2LXXKlr0pov3rd2oQIb9Nz9hV6ufQiKrcBIuzWSp+qi4EyEl8
	 WkKMj18qQ3uJy9cgzWmMJGdS19sbIMpQWjrmLjFne43BjHxVQUKZwe9B4DKVBk844D
	 5FMyAb2lPJEnw==
Subject: Re: [PATCH net] net: bridge: drop packets without an Ethernet header
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: razor@blackwall.org, idosch@nvidia.com, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shmulik.ladkani@gmail.com,
 bridge@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org,
 stable@vger.kernel.org
Date: Wed, 30 Dec 2026 11:55:11 +0000
Message-ID: <179863171188.2435140.12543165480348820645@kernel.org>
In-Reply-To: <20261228115219.875-1-sbfmt06@gmail.com>
References: <20261228115219.875-1-sbfmt06@gmail.com>
X-sashiko-severity: Critical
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

Critical: 1 · High: 0 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] net: sched: incomplete fix leaves act_mirred ingress OOB
  write/reads open
- [Low] The commit message justifies the '< ETH_HLEN' comparison in
  br_handle_frame() with "There can be more, a VLAN device with…
- [Low] The new drop in br_handle_frame() (net/bridge/br_input.c, lines
  367-368) jumps to the drop label without setting `reason`, so…

--

net: bridge: drop packets without an Ethernet header

This commit makes br_handle_frame() drop packets that have fewer than
ETH_HLEN bytes between the MAC header and skb->data. Such packets can reach a
bridge port when act_mirred redirects them from a device without a link layer
header, and the ebtables snat, dnat and redirect targets could then write
past the end of the payload into struct skb_shared_info.

> Drop packets with less than ETH_HLEN bytes between the MAC header and
> skb->data. There can be more, a VLAN device with reorder_hdr off leaves
> the tag there. bpf_redirect() and generic XDP also check for the header.

[ ... ]

> reproducer does not crash the kernel anymore, and ping still works between
> bridge ports, with snat and dnat rules, and with a VLAN device as port
> that has reorder_hdr off.

[Severity: Low]
This isn't a bug in the code, but does the tested setup reach the case with
more than ETH_HLEN bytes?

vlan_do_receive() doesn't re-insert the tag when the VLAN device is itself a
bridge port:

net/8021q/vlan_core.c:vlan_do_receive() {
    ...
	if (!(READ_ONCE(vlan_dev_priv(vlan_dev)->flags) & VLAN_FLAG_REORDER_HDR) &&
	    !netif_is_macvlan_port(vlan_dev) &&
	    !netif_is_bridge_port(vlan_dev)) {
    ...
}

For a VLAN port directly on an Ethernet device, br_handle_frame() would then
see exactly ETH_HLEN bytes, even with reorder_hdr off.

A larger distance seems to need a stacked setup, where the VLAN device with
reorder_hdr off sits below the actual bridge port, for example
VLAN -> bond -> bridge.

The < comparison still looks right. Could the commit message describe the
stacked setup instead, and could that setup be tested as well?

> diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
> index 74f8436dd905e..4ec5b150ad0cb 100644
> --- a/net/bridge/br_input.c
> +++ b/net/bridge/br_input.c
> @@ -361,6 +361,12 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)
>  	if (unlikely(skb->pkt_type == PACKET_LOOPBACK))
>  		return RX_HANDLER_PASS;
>  
> +	/* act_mirred can redirect packets here from devices without an
> +	 * Ethernet header.
> +	 */
> +	if (unlikely(skb->data - skb_mac_header(skb) < ETH_HLEN))
> +		goto drop;

[Severity: Critical]
Does this check run early enough, and does it cover the other receive
handlers that act_mirred can reach?

tcf_mirred_to_dev() still injects the headerless skb into the ingress of
any Ethernet device, and br_handle_frame() isn't always the first
handler to touch it. If the bridge port is a balance-alb bond and the
redirect targets one of the bond slaves, bond_handle_frame() runs first:

drivers/net/bonding/bond_main.c:bond_handle_frame() {
    ...
	if (BOND_MODE(bond) == BOND_MODE_ALB &&
	    netif_is_bridge_port(bond->dev) &&
	    skb->pkt_type == PACKET_HOST) {

		if (unlikely(skb_cow_head(skb,
					  skb->data - skb_mac_header(skb)))) {
			kfree_skb(skb);
			return RX_HANDLER_CONSUMED;
		}
		bond_hw_addr_copy(eth_hdr(skb)->h_dest, bond->dev->dev_addr,
				  bond->dev->addr_len);
	}
    ...
}

Here skb->data equals skb_mac_header(skb), so skb_cow_head() is asked
for 0 bytes and succeeds. With a 2-byte payload that ends at skb->end,
the last four bytes of the bond address land in struct skb_shared_info,
including nr_frags. The user controls that address.

The skb then goes around again to br_handle_frame(), takes the new drop
path, and kfree_skb_reason() ends up in skb_release_data() with the
corrupted nr_frags. That looks like the same crash as in the commit
message, still reachable from an unprivileged user and network
namespace.

Other receive paths also assume that the Ethernet header is there:

- netdev_port_receive() in openvswitch calls skb_push_rcsum(skb,
  ETH_HLEN) for any ARPHRD_ETHER device, which can hit
  skb_under_panic() if the headroom is too small.
- hsr_handle_frame() only checks skb_mac_header_was_set(), then reads
  h_source and h_proto and calls skb_push(skb, ETH_HLEN).
- macvlan_handle_frame(), ipvlan_handle_mode_l2(), team_handle_frame()
  and vlan_do_receive() read the Ethernet addresses, which can be past
  skb->end for a short packet.

The note below the --- line says that act_mirred can't refuse these
packets because of setups like ppp to ifb. Doesn't that setup use an
egress redirect into ifb_xmit()? ifb_ri_tasklet() then sets skb->dev
back to the device from skb->skb_iif before it calls
netif_receive_skb(), so want_ingress is false in tcf_mirred_to_dev() for
that case.

Could tcf_mirred_to_dev() check for the Ethernet header only when
want_ingress is true and the target device has a MAC header
(m_mac_header_xmit)? That would cover the bridge, the bond case and the
other handlers in one place. Or is there an ingress redirect setup that
relies on passing headerless packets to an Ethernet device?

[Severity: Low]
Should this branch in br_handle_frame() set a drop reason before the goto?

When a packet with fewer than ETH_HLEN bytes between the MAC header and
skb->data gets here, reason still has its initial value, so
kfree_skb_reason() reports SKB_DROP_REASON_NOT_SPECIFIED. The other drops in
this function all set a specific reason.

On the transmit side, br_dev_xmit() in net/bridge/br_device.c gets a specific
reason for a frame too short to hold an Ethernet header:

	enum skb_drop_reason reason = pskb_may_pull_reason(skb, ETH_HLEN);

which returns SKB_DROP_REASON_PKT_TOO_SMALL when skb->len is less than
ETH_HLEN.

Would SKB_DROP_REASON_PKT_TOO_SMALL, or a more specific reason, work here
too?

> +
>  	if (!is_valid_ether_addr(eth_hdr(skb)->h_source)) {
>  		reason = SKB_DROP_REASON_MAC_INVALID_SOURCE;
>  		goto drop;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228115219.875-1-sbfmt06%40gmail.com
