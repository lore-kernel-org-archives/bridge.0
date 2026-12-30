Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630070;
	b=mL6Leo3MoQk6KKfWuFngW656XtKZWHEfzQH8ZFSOMtxdBcXV2AqsZ7cI1TwUBAu6ginD
	 1Z/PIddN8cZ7TnjVpgyFbTAl7kmSRpENlXL8aRZmMy4afRRbielSmEMlOlRDBQ63EOD87
	 Mcx6pqBDWQ3WGU9RkTPiCyxhO8eneRxSIW2PTBVI3DX/lgKb+x1rnzREeWUWd+HkZqO/t
	 nFlibVsgP8nvXLkno87d1yls0oe+ZU2Isd4z7YVLXEdmMGc0jTEEK6cyW5omP09rxgPWT
	 2TuwMXB5aDjQKjplBtBccBNerLc5598BH9R4Sd/PSwxbhOIgQJQ5OS1gIOqOcfj2/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630070;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vNF3k5Z9o3hxcXFBMRoujefXD4qxjE/WH2amfJMaQy4=;
	b=5jEW4n4B31+YdcRSYZBVYLvyO/YQy4suPwCmN7Sf4V0g5ZK0cJP53T3Ge3LqNgFfJ5BX
	 /2FJ7Cj53YQHkBMjBtVuqqyABd+L0cszgT/9Zmu6lmW8oGKWdrOEQDt7VPgtJyJRlJaw8
	 O1q9eJc3ZTya6TVkdiI3mKkoaWkGJkfNIZgmkYOQqzAgzeVgYWlFP63NsKg3eodUbYqiq
	 0Cyg1zSl3jmPHQGVesbOqcopPPjcbQFcv7b6yK9n8DHa2Q3OPnd3ju1xUMn8T1q9eFjCD
	 zhrL7EMBMI+x0W7wr9uZ+prBr3OyfiT3tiscPFc20oALkbk3WyOK9pIkjNL2Fcy9SAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fP6MAkgk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AFB606A335;
	Wed, 30 Dec 2026 11:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fP6MAkgk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 720521F000DA;
	Wed, 30 Dec 2026 11:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630070;
	bh=vNF3k5Z9o3hxcXFBMRoujefXD4qxjE/WH2amfJMaQy4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fP6MAkgkwd8GNAdp7/mnrxqGl5f+Ud6wbEfaS9xml/PHuTV9aKaZLRQ1D7Ud629/t
	 TVWSzm5WvjkCRVvVUjPCoG6l4XytOaBNOnVaUIwDjIPjuoKjL4zX0zKD8uynMSwmeg
	 MMYgTJd5yk7x8ofOYEdTIcUpBTvNWWUB0VCi3XCe+hRYpU9W7t1XHJy4Se8I145oBd
	 pn27bOibyDMElNpCI+D6IyMiB4BB1uVMYoUc/pDnOYBjQYBHQJkkl07rVg/4KR4lEc
	 mY4trbtOukqhKzp2K5I+mvE7PtK9+COexHFrbjcAVBIbMQejIF2VL04kJuTv4r5D+G
	 QAjroZ8397TPQ==
Subject:
 Re: [PATCH net] bridge: Pass STP and LLDP frames through the LOCAL_IN hook
From: netdev-bot+sashiko@kernel.org
To: idosch@nvidia.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, willemb@google.com,
 razor@blackwall.org, horms@kernel.org, jiri@resnulli.us,
 bridge@lists.linux.dev, karol@lacina.io, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 11:27:49 +0000
Message-ID: <179863006900.2435140.8931680971187310191@kernel.org>
In-Reply-To: <20261229112549.769437-1-idosch@nvidia.com>
References: <20261229112549.769437-1-idosch@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] BPDUs and LLDP frames that a bridge input rule sends to
  NFQUEUE are dropped even when userspace returns NF_ACCEPT.
- [Low] The patch is tagged Cc: stable but does not mention that the
  shared LOCAL_IN path it now uses was corrected by 98382d41f92f ("net:…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but
  Documentation/networking/bridge.rst:81-82 says a port in the…
- [Low] This problem wasn't introduced by this patch, but the comment
  above br_handle_frame() (net/bridge/br_input.c:351) says 'Return NULL…

--

bridge: Pass STP and LLDP frames through the LOCAL_IN hook

This commit makes frames sent to the Bridge Group Address (when STP is
enabled) and to the LLDP address traverse the bridge's LOCAL_IN netfilter
hook, instead of being passed up on the bridge port directly. It does so by
removing the dedicated return paths for these two addresses in
br_handle_frame() and using the path shared with the other link-local frames.

> Cc: stable@vger.kernel.org

[Severity: Low]
This isn't a bug in this tree, but should the changelog or the stable tag
mention commit 98382d41f92f ("net: bridge: fix skb leak of reinjected
link-local frames") as a prerequisite?

The shared LOCAL_IN path in net/bridge/br_input.c that STP and LLDP frames now
use was corrected by that commit. It added the *pskb update in
br_handle_frame():

	*pskb = skb;
	__br_handle_local_finish(skb);
	return RX_HANDLER_PASS;

and the free in br_handle_local_finish():

	__br_handle_local_finish(skb);
	kfree_skb(skb);

If a stable tree took this patch without 98382d41f92f, would STP or LLDP
frames replaced by skb_share_check() be passed on through a stale *pskb, and
would each queued and then accepted frame leak its skb?

98382d41f92f carries its own stable and Fixes tags, so it may already be
present everywhere this patch is going.

> diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
> index 74f8436dd905e..1eb5ab5f7a28c 100644
> --- a/net/bridge/br_input.c
> +++ b/net/bridge/br_input.c
> @@ -401,22 +401,12 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)

[Severity: Low]
This is a pre-existing issue, but the comment above br_handle_frame() in
net/bridge/br_input.c looks stale:

	/*
	 * Return NULL if skb is handled
	 * note: already called with rcu_read_lock
	 */

The function returns rx_handler_result_t, an enum from
include/linux/netdevice.h, and reports handled frames with
RX_HANDLER_CONSUMED. Could the comment be updated to match?

>  			if (p->br->stp_enabled == BR_NO_STP ||
>  			    fwd_mask & (1u << dest[5]))
>  				goto forward;

[Severity: Low]
This is a pre-existing issue, but does the STP section of
Documentation/networking/bridge.rst describe this check correctly? It says:

  * Forwarding: The port is fully operational and forwards both BPDUs and
    data frames.

With STP enabled and no forwarding mask override, br_handle_frame() delivers
received Bridge Group Address frames locally rather than forwarding them,
regardless of the port state.

> -			*pskb = skb;
> -			__br_handle_local_finish(skb);
> -			return RX_HANDLER_PASS;
> +			break;

[Severity: Medium]
Are BPDUs and LLDP frames now lost when an input chain rule sends them to
NFQUEUE, even if userspace returns NF_ACCEPT?

With this break, and with the 0x0E case removed so that LLDP frames take the
default case, both kinds of frame reach this call in br_handle_frame():

	if (nf_hook(NFPROTO_BRIDGE, NF_BR_LOCAL_IN,
		    dev_net(skb->dev), NULL, skb, skb->dev, NULL,
		    br_handle_local_finish) == 1) {

If a rule queues the frame, nf_hook() returns 0 and br_handle_frame() returns
RX_HANDLER_CONSUMED, which ends receive processing for it. When userspace
later accepts the frame, the sequence is:

nf_reinject()
  entry->state.okfn()
    br_handle_local_finish()
      __br_handle_local_finish(skb);
      kfree_skb(skb);

So the accepted frame is freed after source learning, and never reaches
br_stp_rcv() or a packet socket on the port such as the one used by lldpad.
Before this patch, these two addresses returned RX_HANDLER_PASS without
entering the hook, so queue rules did not affect them.

With the kernel's STP, if all BPDUs on a blocking port are lost this way, can
the message age timer expire and move the port towards forwarding?

br_message_age_timer_expired()
  br_become_designated_port()
  br_port_state_selection()

Could that turn a redundant link into a loop?

The changelog says:

  Note that BPDUs and LLDP frames are now subject to the rules in the
  input chain and need to be accepted by rulesets that drop or queue by
  default.

This seems to hold only if the ruleset itself accepts the frames without
queueing them, since an accept verdict from the queue listener is not enough.

Could reinjected frames be delivered on the port from the okfn, or could the
changelog state explicitly that queueing these frames loses them?

>  
>  		case 0x01:	/* IEEE MAC (Pause) */
>  			reason = SKB_DROP_REASON_MAC_IEEE_MAC_CONTROL;
>  			goto drop;
>  
> -		case 0x0E:	/* 802.1AB LLDP */
> -			fwd_mask |= p->br->group_fwd_mask;
> -			if (fwd_mask & (1u << dest[5]))
> -				goto forward;
> -			*pskb = skb;
> -			__br_handle_local_finish(skb);
> -			return RX_HANDLER_PASS;
> -

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229112549.769437-1-idosch%40nvidia.com
