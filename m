Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715890;
	b=IDYoqQ7w6MXgtS8zalQeyKRwWLElrDvGGu3nepvq3UjRIrkVoMRichrTaK+zqkXPLAjo
	 9UwGRP1Dxc3005mnPPBAmaMGNyg9a/LQjH6IpU887DcO8vtBt+e0456kdK5rW/dXJdAM+
	 3J4Ai6aOQdGsLaFBAbgSTGzgy+b+cWPUMK18t9Gncz0KYMaaOTajt/MnrcfHmKCw5IqFI
	 ZhaB/O6NK6fnoVV38Z8qpXgQdJ6SMMJSRuWIFwuCT29UuK+DmKBi9VRsL/rXB36YR67Y2
	 MqF2obt9X7ear+sKtzcIzmKC2dc8pEI6Z5UiLv13290vcIw29CBoi38GlljsQcA0wog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aDhjMZVMVO44jwXexkRkW/lscYnl3jJ/QBPTzM5qXKw=;
	b=IuTy2k+n3TdR32XEcM3ibCPIZJfYPUbhMg94di4DPlohE11V3wlJX5bNOGrnrgxphT7s
	 aZ+Or9SBJsLbNaEHdmsjyH6IIKGYDOIxhBbTKTO8+zVBqfxxdnRCPFZWDRc09apVwmdza
	 fL9lJYqy1Y+Td2OfYwkz0bR+oN0fkD7C3r9VPg8RJV/HB5t33CEAviDO0xDir1kPXZXE5
	 4zT6zOw0ck5ltTpfn0s1+/wGJiN+uWlsNfx24N+K9blJB0SreEFunONC2LLKmY712kUyu
	 IY++Quk9kmO1irNkGdxAbFpD2OS5UexMmItFRPstxySVxmpuAJwzoPDYzEsjb/lCVvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MEKrqFJN;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D136A606A32D
	for <bridge@lists.linux.dev>; Tue,  8 Dec 2026 07:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D136A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MEKrqFJN
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso4278389f8f.0
        for <bridge@lists.linux.dev>; Mon, 07 Dec 2026 23:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796715888; x=1797320688; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDhjMZVMVO44jwXexkRkW/lscYnl3jJ/QBPTzM5qXKw=;
        b=MEKrqFJN2Xt/OoL9j1IspLf28lMPS07RaI6XkQqM8iLOgrMTI0QbYLWHaVREn/fpHV
         oARv6NPHIK20+5ojiV104bWshfcNYKbq+98uIBRsQ8shj/Tn+5hTnEjT3NuIplW0jU8M
         wgjFCZZcBDZGqx5vks9QH3LN3n7WPuR4AtiomeZWBRbW3SrlBCgH4KN3iUOcK+q6Ramb
         E3XD84KhDJi+j1aJsF5kPMLajszSA9HYFtB9QiuazCgL9J1j6gay5Xuk2WzCLMmgAP2A
         Rr66mWnvMtum7QLMgLVOGryyR+dSzgLlZZTVj2l855ece4TncYYUEKpifdWcjj73kGD/
         EAOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715888; x=1797320688;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDhjMZVMVO44jwXexkRkW/lscYnl3jJ/QBPTzM5qXKw=;
        b=tT1oj6fj64CWbv9qHtk8gJyZA8lr1OMUomn1v4HF5fjiIFwLfkI2IDRvRheFQ4WaBf
         LNLprttd7zSNVKaZWTimFecGJSKbdmWxFHpYFCz9psSyDHtn6yeFL+Rnqb7kkMTge76y
         ZU2e/IHvYBBjMptK8oPignBrmuytGDZDCr9lxQ9e0HwFrszEoqntxv/ptE4JVV4BEz6l
         At3d5fuyxdKxyvtKOYfvIw9VVhbxJqkHKUtHvUZ98MxeK9p6WVkl/XnBMdgrPZaYra/h
         6junRggk7l9aI6YoEjKgoqL5Y6iLHibzuZUUfDo+ECDTQNZoBNwRl/5GuVf90E7FeE5D
         pFUA==
X-Forwarded-Encrypted: i=1; AL+hErFX2rYjZtnYSZzGoQEYazWpuw64J879vmFrY9wh6oTGViw7PU6PyfBArkT+Gq26kJ1+lsZepi4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEp/Jna7lVJiXRjpsqSuheyzz6erHdfNsvl9PziXSCKAOSY3zVG
	fuq5K6+ieteWfTe2NzE6cfn5VRH/rfdRQWcxoxXtkIti3jBcL9DfOhbnJZ5yskvNApI=
X-Gm-Gg: AZFdTZc7afIMDAPiAyati5s5lieGzqNwjq7no/0C6dMbpLIfAgnQ6DUDUAPsw66j8Jd
	cBSnmYjUw9U9pPs4m0ao+nz8OzuO+MAC9hHb4Nfi9+zPmX+C68ckB2N71CkTacpTidUNI885rhm
	p/ZmbCn0Ky/t9UsPXjACvq7R8LM31iQmkSsvlMMzNVhg9eJA/v2Fd05QUH5nVLcNGWnDYkQP6HT
	lahuOSjUQw+B4P4OcIDeGp7Bb2sUKmijEM+3cklEcu/fCfEB1zA1H0BJt0eIxwWIm+iHTY7mtuV
	E573a2WkfoGREhbG3SNdZOSVpllTVS+uCB9UEOPWe+KAAaUBcGF6JR1y7j5XVugkUVMG74XQEZe
	On/Vp7bEn9ubJfHl/e+9kjfORvAgV8Y7Uyu1au8zIjZNdxHWw9BBkriWQ5iF0/GlBer3BFQ38N7
	q5XVizOi8hP9N9FTIbbV4oBGiB5C5lmqWhKCPlWtD7ux1OKnMMzW/j/l+Xb33/VWzh7AGkOH8Nt
	KVlB3h2W1ryNnQQjHlgFvNKUko4LlEoMHMfhN7wGqFbWRuStAOurB5h5I21NIqo3z3bBBSJt8kF
	F6jnZvirRZNw8keE/qHeG/7tktryVFbimGyEpZk+O0yAzuzHPvomU/A2fw==
X-Received: by 2002:a05:6000:29ca:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4d1e9c1552bmr19599208f8f.27.1796715887624;
        Mon, 07 Dec 2026 23:44:47 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm29096159f8f.34.2026.12.07.23.44.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:44:47 -0800 (PST)
Message-ID: <4f966247-822d-47ff-b08f-11e8269144cd@blackwall.org>
Date: Tue, 8 Dec 2026 09:44:46 +0200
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
Subject: Re: [BUG] net: bridge: use-after-free in br_dev_xmit() when
 skb_vlan_untag() replaces a shared skb
To: Dingisoul <dingiso.kernel@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, bridge@lists.linux.dev,
 netdev@vger.kernel.org
References: <20261208004820.3727920-1-dingiso.kernel@gmail.com>
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261208004820.3727920-1-dingiso.kernel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 02:48, Dingisoul wrote:
> Hi Kernel Maintainers,
> 
> I hit the following report while testing current upstream kernel:
> 
> KASAN: slab-use-after-free in sk_skb_reason_drop
> 
> on commit: 55b53566aca7 (2026-12-06)
> 
> Root cause: br_dev_xmit() -> br_allowed_ingress() -> __allowed_ingress()
> calls skb_vlan_untag() (net/bridge/br_vlan.c:593). Its skb_share_check()
> clones the skb and calls consume_skb() on the original, dropping the
> bridge's reference. __allowed_ingress() does not hand the clone back to
> its caller, so br_dev_xmit() is left with the original, whose reference is
> already dropped.
> 
> br_dev_xmit() therefore keeps using the original skb and passes it to
> br_flood(). The port's ndo_start_xmit (dummy_xmit() here) frees it. That is
> the "Freed by" stack below. The other owner (pktgen) then drops its own
> reference on the freed skb, which is the use-after-free. The clone is
> leaked.
> 
> A similar bug in the receive core was fixed by c0bbbdc32feb
> ("__netif_receive_skb_core: pass skb by reference"). The fix below follows
> the same approach: pass the skb by reference through br_allowed_ingress()
> and __allowed_ingress().
> 
> Proposed fix (not yet a formal patch; happy to send a proper one if this
> looks right). With it, the reproducer runs clean under KASAN (also with
> several concurrent pktgen threads), and the frames are still forwarded to
> the port:

Yeah, I know about this bug, it is not new. Please send a formal patch.
Just simplify the fix a lot, we don't need this ptr set sprinkling all over
the code, __allowed_ingress() has one successful return so set *pskb = skb
immediately before that return instead of after each helper call.
Also please target net-next.

Thanks,
  Nik

