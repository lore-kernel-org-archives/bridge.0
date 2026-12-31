Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733077;
	b=RKWtmrdQA1sDbpg40CJpY/X8JQu3QrXR/c8t5WKLiXeGFaE9CP/HGvKv4qVB0fA1UOTR
	 maC9wNzuSwn7dDpEhejkTaYmEsKibFEq3ub4FFSiBq2Uvif6MHvuaBa80VL6cCTL9YAhj
	 1DNkm8npOfjegx0MUWPZcIpd4zTTwagHDNite4EgyBhorZIjmHPmh6xalrAaMdBcBm6VL
	 nproT3BnoML9ZDNhslN9dvlrEY9ABgJtcxsD53ZCN+pBJuEX3Xnpc28ZHOAUyrofyl3RG
	 GozQJ+JO0SXI+3mN3eKkeLrKJ8gcZRaRJpjDIgf/7T+y6+dKomNnp05D7wZDxxuSRmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CU+lMX8RKh8RV/JaudXwHmljlIB5r6IjOxGtb3ZnmLY=;
	b=TB73YqKFnoF3cGfb9OEwpFQWxhxNtNdQp0pqRyHUGcG2H3BvAzYGhozrt3dywMjMnQNQ
	 dBFI3dlYALHvH8r9vX8oU+UPqfNaZdD2U+1MyvCDEyP/CiZJ5QI3+62Pzm81ugOqt1wEh
	 4TYHsOACYakkXNsqNwoZWLPYjLx+OEa/3MmlWcUDuSXCiHO/16eOwREqrgYgfip2nwwZ3
	 sssVh5dRA07tmemBKO8HGKu191kSDSxhB6S4p/0oif/86Ai7KrAPApZVxK1dzoLoakKjp
	 TXZS2bolhGEh6yyjPCSkmEOV1CR66LOQs8NNNCAgaTczs3wD9DwuF/oUxOtKLpzCBfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="Z6WiVO/I";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03499606A683
	for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 16:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03499606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Z6WiVO/I
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so55738195e9.2
        for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 08:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798733074; x=1799337874; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CU+lMX8RKh8RV/JaudXwHmljlIB5r6IjOxGtb3ZnmLY=;
        b=Z6WiVO/IgPki43TUEzDRDniV5PszjwOz3aUKiHkwbaxOs7HbWsiWugoq2ePGQnZHIx
         4A2dwKZETR9eCQdIgE1NrCudjlyo5+ke9ipdgADb7bK9COGD0zhH0Ky1lQ93Zu3zUOq6
         RxxmJUxPbbMTkJgVkZT4wDfXXwsOBhaR0eTf4XIMGjRRl9fRpiJWEBZFSYRAnhkEwi9v
         YuWcjdTAJI0JrJRcK4fTPA8wriKL08Lo62EbHCF1iqXNOutsvsn9XOFwRzdWKrbzd6ot
         /VrybsoDJuOYG8rUdn99ktSD7/DimroFHWGkVnyIiIhVZkknDlFZSufDtxE6tnGpn7UY
         5ZFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733074; x=1799337874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CU+lMX8RKh8RV/JaudXwHmljlIB5r6IjOxGtb3ZnmLY=;
        b=ay+SuNvl5ZHybl1bssVR4ZeDT4V4nWiPC/AUrhcGsYbIKKTMTTg86Hr5dzxYSMhpXw
         WPx7rWCQI3xr/solPHzURv9ONNzvi6lss0st/0z9cs3QVrH+YLxkL6zb8XY5A+J2k0VE
         zbRNKljXCwg0gULGnt43ijQ6NV1vI4WH0mwrMbJWkXzfNWENw3boEzQr6Fj/D0TnZW8I
         0c54SW0Wcttn6v24rEW9rufujlVdB3gQ2Xb8GTZ1IGn93vF7qH8979wOWiFgVbOs7m/q
         VBKicukieywVlcqSiSzoRp8rFUe9CtGKHJkQzOkN1r8JcCCvEHq2o1qMQuyrM0Lpv6Fl
         R9Vw==
X-Forwarded-Encrypted: i=1; AL+hErFIBn3WRCT7cgsIHVYguBoOsiM3UaNGLBaWyw43vdJgQ+NMDgteOE8UcnpUP/6Jj3MOo989OWA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHgQ4EzWUlAz+bSwMQM49izGIJ/dkZ8WR8VcCzQLUb9FjFOqQXN
	YvHaSQEp9LLMVv+dy7Gm8GFNCl0W+wxrvTtvsnrRHAAwjmPDTdf1nHZipRACknN19P4=
X-Gm-Gg: AZFdTZfQ39Lqwkts7htMY5GRBmDqlWQJP7yKvaav7+KNjwFjlz+3gv5a2Xs06V2gfE4
	4/hC3HQ8m06swNS7NcH3lROAiAig8Jgmicu/0JfobLrkZU15rdM98UFPDEpdpPOVRXAgRdmTiaR
	7NM3lyoDLaegoN/taEvAP2xb80IdZBAYH+s/EVDxyGtMAAtajvdWGxBjpuUivN6UqH+/FB/z7Sl
	fGcmI+n50zSZ5uXT5Dn1+VSlWZFodw5sCgvoPu9v2pWfGm9R6xedfLy2x7SPiraM+k90zkTGVS0
	0IEsTAbVatWB27A4+koHuk322bfUeNJxVxtAaT8fRv5rATavvsrGMjStRU1vKxhPPAOoS8l2TlM
	XYNnJ9fjvjEBJwe70618KQ67TfH2L5XJb3ctbMxHdXSl0U3ZY5IFtPM6oLyjAX8w3r/Dlx0gBVg
	8FabMAopLuExzoUCtfrJJ2/Y2nX/lVZOsIiiafRjaLcmpq6YwC96sJ0pvoi1Vsk9+78celeF5Mp
	+TUc4oWaUgrlLcMtaiD7gyn0FYBNSHP7U01lu4L5HukmKhTDIyzsF3m5ssLScVNao085HNFrjYA
	6yJlSDvD+K+vwtKkJv9pxGvPcDJidGpM07isMlzrO+UFUsCkFBSR6NgvaFJ53pQRwEN1/hOdBcv
	3
X-Received: by 2002:a05:600d:8492:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcf8b8a7amr308514235e9.28.1798733074102;
        Thu, 31 Dec 2026 08:04:34 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm715971255e9.10.2026.12.31.08.04.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 08:04:33 -0800 (PST)
Message-ID: <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
Date: Thu, 31 Dec 2026 18:04:31 +0200
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before
 forwarding
To: Nima Shirzady <shirzady.1934@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, bridge@lists.linux.dev,
 netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261231153734.410780-1-shirzady.1934@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/31/26 17:37, Nima Shirzady wrote:
> bpf_sk_assign() can attach an RCU-borrowed listener to an skb at tc
> ingress. Such a socket is held without a refcount and is only valid
> within the RCU read-side section.
> 
> The bridge rx_handler runs after tc ingress, so an skb that carries
> such a socket can enter the bridge. For a unicast forward, and for the
> last port of a flood, __br_forward() forwards the original skb rather
> than a clone; br_forward_finish() -> br_dev_queue_push_xmit() then calls
> dev_queue_xmit(), which queues the original skb past the current RCU
> section. The skb, and its sock_pfree() destructor, can then run after
> the borrowed socket has been freed, i.e. a use-after-free.
> 
> setup_pre_routing() already orphans such an skb ("Must drop socket now
> because of tproxy"), but only on the CONFIG_BRIDGE_NETFILTER path; the
> native forward path does neither. skb_do_redirect() and act_mirred
> orphan a prefetched skb for the same reason, see commit 47a06e426ed8
> ("net/sched: act_mirred: orphan a prefetched socket before redirect").
> A clone never carries a socket (skb_clone() clears skb->sk), so only
> the forwarded original needs orphaning. Orphaning earlier, before the
> rx_handler, would break local delivery, which consumes the assigned
> socket synchronously within the RCU section (br_pass_frame_up() ->
> netif_receive_skb()); __br_forward() is the single point on the
> forwarding arm that every non-cloned skb reaches.
> 
> Orphan a prefetched socket before forwarding, as the sibling paths do.
> 
> Verified with KASAN (generic): a cls_bpf filter on a bridge port
> ingress assigns a listener to injected SYN frames via bpf_sk_assign()
> with no action attached, so the frames continue into the bridge, which
> floods the unknown-unicast destination to the second port with the
> original skb. A plug root qdisc on that port buffers the forwarded skb
> indefinitely. Closing the listener, waiting out the RCU grace period
> and then releasing the plug frees the skb afterwards; without this
> change KASAN reports slab-use-after-free in sock_pfree() from
> skb_release_head_state(), with it there is no report.
> 
> I investigated this issue with the help of an AI assistant. Prompted to
> sweep the forwarding paths that can carry a socket prefetched by
> bpf_sk_assign() for ones the act_mirred fix did not cover, it identified
> the native bridge forward path and drafted this change; the KASAN
> reproducer described above was also written with its help. I reviewed
> the analysis and the patch, and verified the fix on a KASAN kernel
> myself.
> 
> Fixes: 7ae215d23c12 ("bpf: Don't refcount LISTEN sockets in sk_assign()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nima Shirzady <shirzady.1934@gmail.com>
> ---
>  net/bridge/br_forward.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/net/bridge/br_forward.c b/net/bridge/br_forward.c
> index 321e634955..e2d70637e3 100644
> --- a/net/bridge/br_forward.c
> +++ b/net/bridge/br_forward.c
> @@ -14,6 +14,7 @@
>  #include <linux/skbuff.h>
>  #include <linux/if_vlan.h>
>  #include <linux/netfilter_bridge.h>
> +#include <net/sock.h>
>  #include "br_private.h"
>  
>  struct br_fwd_dst {
> @@ -110,6 +111,11 @@ static void __br_forward(const struct br_fwd_dst *fwd,
>  			kfree_skb(skb);
>  			return;
>  		}
> +		/* A socket assigned by bpf_sk_assign() at tc ingress may be
> +		 * held without a reference, don't let it leave the RCU section.
> +		 */
> +		if (skb_sk_is_prefetched(skb))
> +			skb_orphan(skb);
>  		br_hook = NF_BR_FORWARD;
>  		skb_forward_csum(skb);
>  		net = dev_net(indev);

No, this is *NOT* a bridge bug! Sprinkling these orphans in various drivers is absolutely the wrong thing to do.
BPF sk code has no place in the bridge whatsoever, this must be fixed at the root of the problem,
go and fix it in bpf_sk_assign. You can check my bpf sk reference patchset, it can be augmented to
fix this too. This patch is also wrong, but that is even besides the point, I'm guessing you will sprinkle
these in OvS, macvlan, nft etc next, which would be wrong, too. 

Nacked-by: Nikolay Aleksandrov <razor@blackwall.org>

