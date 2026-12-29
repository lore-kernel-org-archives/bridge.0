Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798517788;
	b=U4fHwcI4OY3hqlbf+J/PRnG/f3IZajqgehbQOHlQf6gF2HL6OAbmu/noeVZecVxCcp5A
	 ZUxC75kjxqSMwqpIoka0wYwhwSdy18T6YPCryyPEtqL8FdCk1s1PpIZl9ILZqXskpkTsC
	 7GLuYU2YouM0axAegRV7Ro/AL6ubnSsj7M71qu5hpDNgDyBuQ1diUEgjcb8x5yhbMS4qI
	 z9uD1WVXyJyKyg81qwnwfNkNN7/a35VkCG6RPe9tK0ECSXkN22CAp/Qxxcht6uxs8vFef
	 6DLLLVO1ZoexgO1dTLXg42EkPOS9aeHToC5LOUQiWzahvoshbkNTHZHqTaXWij8fsvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
	b=oJAGZBvRw9FE7KE0HEQED9lxT95yr60FnfxT0PzPM1n5Bg8VoR35fgtlX6Gqordr6VdS
	 8hm58ygPC+/oFQOEet/AxwZ9x+ct1etQ++yThOGf6hz7Q4uPkd6lBNZ1PD20A1SWzuIlL
	 2hako4SY9oe3SA+cY5WnQ9H111FE6he+j4oKZW+J+HCwO1a2PU/7iZk+ytvNpNbNC/Y/8
	 FaD3W8MW1aBtUy/P9t+MOvWwejdrw6A50Ay1/C3BKVZEtPbDbxA90IDVXEo0e7BfHHFtF
	 s68hKcvAksDcBPWaTZYmRfM/D0ZbVZCFu5EfkxIb8qovAUfRoQ4XPMmT/oeI4HH/Y1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzTJabeS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A43606A330
	for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 04:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A43606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzTJabeS
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so8250102a12.2
        for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 20:16:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798517786; cv=none;
        d=google.com; s=arc-20260327;
        b=kTptOH5300UAag62bK3pHOJNnmDoyKSbNYpOq63s1LDThMU53T9BU0hU/2zugbFnyq
         gLzpVpb7V1K7u0jXavBegXsvv2ofLp4jx7ugIvK+ZTKwnX+AN8Ma2Ath/qWAUh78odzK
         GyuFZ4jGE+0uFT3qPOrlhI+VkCct4rXq0XzODHzXD7uvvhaRkY10UotY6X1Alk4e9VzD
         HmduBluRVmxivVwg5/GDXKkKDHNEw0kKiswfxMZkij8vXXbnlNx9BscKkvfLhQWdQ6NB
         p7oR/exiEivAU2cPoX7qsjuK+EEWlBg3SS9JcR1Xvp7FMKKCYcoSZEHAZeli7LNTVAm2
         JKFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
        fh=TkVWmh0k/dF2VbAW4xKFePdX1MWlDTTO8uuqwRrm0Do=;
        b=A99EV55UbTfcbiHDuogsWec2WZathOF7NX6Y7w4h0GjWxyo4CLyimxXX3Q9IIKkHIj
         DTcnub/ZvXPsHCRgP29k+P4AjVla9f7XkECpRI2qb2JTV3RggMhn8Nafw0i2xvA5RIL+
         7CNTQZEwoumQ+gosmgMq74svh9TuZJMtvz7eBW1hPkDtyN4s8T531YII1cg9FjO6l6Qo
         cXsVEfkAr5qpshLherrDD7pJ1xDXt0pJJvajWFQc8MuOCAHMi57SCQE41yU91YjcEkoD
         EAtli0VcVNsTmGvPrZ+vvvoL76u4C1d0HpPj/d3e1tpaib+MB/uQ0faKYs6vuHWSWW3q
         CfCQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517786; x=1799122586; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
        b=VzTJabeS4rt8YiNvkoiTpHNRgoYuMfPJjNWdf3omgW5GH0Fm/IXvw/L7K9SZORBwI9
         0xdu+inF+a/flhGCxNawfQ55JLFjjMwyCnk8zbMU7T6XlrFhl1hBnOFf+6TR3PG2qafq
         jBXbhTxk+J6bgdJ+k/XJGWXHKkMS1kzo0dJJd012xiAefGeUBPay6L+AzXPuODRVKouM
         M0Z3vMJuvzMtmYPV/LnduPJcKLBcZ1+TEOW915xhvJUdCHA7IaG4PWQHGeWzqiqcl065
         M69O8aMbrqcxE9ibI+viWrfvbvgjVR77D/lE3YFgXE+nHx4VH2KJepcfEj0u53IdQ7Zg
         EzVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517786; x=1799122586;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
        b=pA/JOM+YyytJZ2IL85utJeCEGtq5big+P1XeAhiHxaKLw0OmMPcGV1ZrUHtNz+agM8
         eZEhtIZSLpeBZe9BXxObYK0lqTfw6UEMrkieo2EhvTjhsxxfuG/vX5v3i6weFoIVo8q6
         bDCjwkkIKw2xK/CszO+RfBOzZHs1BFTG9FAoNb9dMZ7KMVlBwd2OHCAJCQGKxAWb6zmr
         9MY+hAd36lxgXLB05MZtgsDSSfFIW1hfvz4VhFWlZYCePf7jolUFoPz5MHN9McmhTZHi
         QT0ckPJGv+DsLRaePTdo7qpYi0zH7v1ivAhQvApwcEyHGQut0CoJFtkyK/gEBDKc/tKr
         B1Rw==
X-Forwarded-Encrypted: i=1; AL+hErGSPArX9T1oJuFCPeKk6s6AljxKnVq+e4BHS9D6BM5xbjz5GUn7JCb/FSORn7i0J6SAZHjb32Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uEK45Y8r5VSf3xq91UYo0LDBLX+8UVH85RHqjObvMsPhIWy3isU
	lH4c9m42clFAhTh5RNzkD1JnYegWJuqDHZvxt7u8vpPTMmP5oPrG+cjqcK5PP5fiMwmBxlJ7M/X
	Q6enQMyIq0mm8wl1O5VtR8H5TG4F/pCU=
X-Gm-Gg: AZFdTZfhvPLQvY7N3B9QkrsgcqQ0kKCRRi+/F/70gggUeYWes5W8STH4+XSzM7dpBFp
	VgEmXYbFtQEf15NXPZwFA2BI8KEndDjsKKN2z9emFRTmD1+gClqcdniwWpqzz4yHl5rhBnzo3lx
	I+KEtQTvmDNKL9cRp1so4wRXQIwptbqlXlnbxZDbXr35cSt3x6ShgZ+YcIt84KNldb1UjoGphOJ
	ErpRXFQWlEiHozBJ7R2y62KmeqktJvhCQiJirOJijEkENaKOIhrwFi14j3HSe8yHh12JHjpW98T
	I5UMDWT4MARt7UgkAYJiHH24t0BdKnMSBtIaTp/PUD4iQZ2XgSWfxiPajePMRxm0s+njgikzC0e
	hxvivx3emuQWMLkZG9iDfcigJs5irLhVf9j3o0lYPdxZhxLCY817yivZQ8rw=
X-Received: by 2002:a05:6402:1f06:b0:6d6:bf01:e293 with SMTP id
 4fb4d7f45d1cf-6d6bf01e600mr6085366a12.37.1798517785806; Mon, 28 Dec 2026
 20:16:25 -0800 (PST)
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223212209.39051-1-juanagusnicco@gmail.com>
 <willemb.3230431235903@google.com> <CACQ4AcjkT+QFBUWa9Ue0C+ek-n+F-OQjz+HnqNxcF4hYuG2sdQ@mail.gmail.com>
 <willemb.2ff2257b5b6f8@google.com>
In-Reply-To: <willemb.2ff2257b5b6f8@google.com>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Mon, 28 Dec 2026 23:16:14 -0500
X-Gm-Features: Aa3M54pF0x0i1VWDujSRkRTvn52u45UQsFPHK5wSYHoF76f6HlfDWM_GpGpPOHo
Message-ID: <CACQ4Acg=Hc51VHeqMJtY49mVMVs8HKKU6QzohjBduMuJJfW2QQ@mail.gmail.com>
Subject: Re: [PATCH net] net: drop wrong family routes to fix 43 type
 confusions in 14 subsystems
To: Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>, 
	Ilya Maximets <i.maximets@ovn.org>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	Simon Horman <horms@kernel.org>, Phil Sutter <phil@nwl.cc>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	bridge@lists.linux.dev, bpf@vger.kernel.org, dev@openvswitch.org, 
	Sabrina Dubroca <sd@queasysnail.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Steffen Klassert <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>
Content-Type: text/plain; charset="UTF-8"

Willem de Bruijn wrote:
>
> Juan Agustin Niccolini wrote:
> > Willem de Bruijn wrote:
> > >
> > > Juan Agustin Niccolini wrote:
> > > > A packet can carry a route of the other IP family, because code that sets
> > > > the packet's type does not drop the route it already has.
> > > >
> > > > 14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
> > > > HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
> > > > and ovpn.
> > > >
> > > > I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
> > > > kernel BUG [1]. An unprivileged user can reach 36 of them through a
> > > > user namespace. There are both reads and writes.
> > > >
> > > > Fix this by dropping a route whose family does not match the packet's
> > > > type. Do it once for every received packet, in __netif_receive_skb_core(),
> > > > and wherever the type changes on a path that can send the packet without
> > > > going through there.
> > > >
> > > > Link: https://github.com/agusnicco/very-confused [1]
> > > > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > >
> > > This combines a lot of code in a single fix.
> > >
> > > Can it be split up, a patch per root cause.
> > >
> > > > Cc: stable@vger.kernel.org
> > > > Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
> > >
> > > > @@ -6299,6 +6300,9 @@ another_round:
> > > >
> > > >       __this_cpu_inc(softnet_data.processed);
> > > >
> > > > +     /* A device may have changed the type of a packet that has a route */
> > > > +     skb_dst_drop_wrong_family(skb);
> > > > +
> > > >       if (static_branch_unlikely(&generic_xdp_needed_key)) {
> > > >               int ret2;
> > > >
> > >
> > > This patch introduces checks in the hot path. It is preferable to detect
> > > and address issues at the root. I think the patch includes a few of those
> > > already, such as in OVS.
> >
> > I don't think the same mistake in 14 different subsystems has 14
> > different root causes. The root cause fits in one sentence, it is in
> > the commit message. It looks like one flaw with no clean fix to me.
>
> There are a discrete number of causes of a previously correct
> skb_dst becoming stale
>
> - tunnel devices that decap but fail to drop the cached route
> - TC actions that rewrite
> - BPF programs that do the same
>

I think that works. I will go with something like this on v2. I am
thinking of a 3-5 patch series covering everything.

> These should drop the cached dst. The skb->protocol no longer
> matching is a strong hint.
>
> The exact number and locations of these possible spots is indeed
> hard to establish.
>
> But we try very hard to avoid adding tests in the main hot path
> like __netif_receive_skb_core, adding cost to every packet, for
> such extremely rare edge cases.
>
> One option may be to keep such a test, but on if CONFIG_DEBUG_NET.
> For instance in a DEBUG_NET_WARN_ON_ONCE.
>
> Or instead where these structs are being cast, e.g.,
>
>     #ifdef CONFIG_DEBUG_NET
>     #define dst_rtable(_ptr) ({                        \
>         const struct dst_entry *__d = (_ptr);                \
>         DEBUG_NET_WARN_ON_ONCE(!IS_ERR_OR_NULL(__d) &&            \
>                        __d->ops->family != AF_INET);        \
>         container_of_const(_ptr, struct rtable, dst);            \
>     })
>     #else
>     #define dst_rtable(_ptr) container_of_const(_ptr, struct rtable, dst)
>     #endif

I had not thought of that. syzbot may be good at hitting these edge
cases and flagging them.

>
> > Also, is the code diff really that big? It adds a new function and
> > puts it in a bunch of places. It does touch a hot path but it is only
> > 4 extra instructions on the common case, and I tested L1 or L2 cache
> > hit rate to be 99.9%. It is not the most elegant, that's for sure.
>
> It's less the size than the precedence of adding a branch to the hot
> path for a rare edge case. That is death by a thousand cuts. We've been
> here before and usually can find a way to avoid it.
>

That makes sense. I can see how adding small checks can add up.

> > A serious option I have been thinking of is to add some quick and
> > dirty padding to rtable so it is the same size of rt6_info. This would
> > reduce the impact of most of these into a crash at most. I have been
> > finding these type confusions all around.
>
> Interesting. Yes everything I wrote above is only _detection_.
>
> > > Additionally, the current checks only detect type confusion when the L3
> > > protocol switches between IPv4 and IPv6, which is a subset of the class
> > > of bugs of stale routes.
> >
> > True
> >
> > Let me know your thoughts.
>
>

Thanks a lot for the feedback
