Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810542;
	b=Q/0evinTyekEoYz/XWM4tfQpeQSF5pYVkbSGuqwnhBezooIESjeuX9OIPXzrBir2FGFx
	 Ua/JFNW+cis5uzNrX6suil8w3QhkDGO5gNLHlZKv+F/PtDePQXsHvxaqcHGEa+AYrQlVK
	 /y0Cl1P/87I3sH/HZjQmmN+OjcYqgVzX+IZgzjfdyPgFn8I5QbkibZ9SuAJz1BXLdIkQQ
	 cYoHSFa5uLKSOy07kuxUfupURduUUegSUswmBAdCg/6WfiBjAu71UiMTMfS6IzlTBCTi/
	 WHypgzIB4bMNEgI26hL8GG8EcFOXspGx3D8svw8OKpu8t4M/9i1pSqQFPoteHtkjR5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iORz/2Y8Ag+bHntE2SA/eHxiOG0+x/jJ9wC+Ae1kjhA=;
	b=JgIPAUQEQymp3HTRGGBvEE7N9BGhEeLKOtFxTFk0/22cipPLypQmaLaVHNPMydiqWOE+
	 eTVApTb9j13xp8h/16ZN5DV0Kn8shn4h1wTiNiyiAMJFbz+/L+QZekS6HtohFs18fQ3Ta
	 x1OaKN204D8FsMOaJeokKdjjIQOT9PzAM5lSNwlKH4kTlxwZNC95ggx8SZC/k8kMFKGKO
	 tLHh0MLDcQTVKVg3SNbDCOhysgAJVGdFPqBQJBklKB3MC/8xmUmoZVYCLNZS1JajwcoRZ
	 JZNstv8v9Ycq7fyjism6mOczAulnGW7GJOK2g0CMKyHg2oaIxpxJ/A4x0OU2E0kWAvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=oJWjsyOb;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE53C606A31D
	for <bridge@lists.linux.dev>; Wed,  9 Dec 2026 10:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE53C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=oJWjsyOb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492f0a1b685so659319f8f.0
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 02:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796810540; x=1797415340; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iORz/2Y8Ag+bHntE2SA/eHxiOG0+x/jJ9wC+Ae1kjhA=;
        b=oJWjsyObWG8vGbQ4mb/W9mvWPhIdu3sAeG7tIh6z5LSda9IKDzArhWx63QWuLdFviq
         G1lS1x/iLsSp7pCmiW9pXTuHx6sSjaAUtGLJr7ZLdoy+C+XvOXw96AyV2zw2p12X+18I
         WNdfdX8Gzt9vmSFSE5HiksnyVqbk0T3H1Wu6ESm4Hfo2qq//a/QZY6zCO7BOOk1wkKid
         qCeYiF8r/+jEhPWTxRR7YaoJDJqQlFiRo6GEEelJQ/5SSYUNk8EK5afc1HKh+uf2utQ5
         3SHOh3BxnXThnJ6sNhdkvMcKRo0NKRYnNOCM7Uwv8tLRxgCJD3qv93gTTycFXLexBBsu
         zq7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810540; x=1797415340;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iORz/2Y8Ag+bHntE2SA/eHxiOG0+x/jJ9wC+Ae1kjhA=;
        b=uBxrEp4atDmyNqPAlNQy79HjE7IeAlRkfvFI3HlA6FAz654gJxBCi8hNQ2TRR1Br/h
         MtbLDdTDcK1XPGFFOzZV49a8LhnmMoZiS9xpmupH2eeqrRneuyuSGSuXGq4WYZIvNUGc
         rTJu3FZ3dhtbDESxqDKC0mkukFKRcNhMvCsmOJ2rYcQnyoV1+41yXRXT9A0ZHZzseZUa
         /WojEEjgHMKCzwhwxrLBxbfUvtsCTBlquBGGHETaV+CO2WDrUBN2BJph05pndyLSLuIk
         o6LfcPU6S4fBfBqCQi7UtHHaGGd2F1oldC3daYtCeM59t18Us/rwuPmAwQOrweEPiAYo
         CCNA==
X-Forwarded-Encrypted: i=1; AL+hErFLRcjR8vBK5abPpjS8ZFzJdenpFIcDicbhEPMjkdFIzF/rmXnfr756t9Q7VoDternJwkkH8L4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGn7e88bMG1vlfn1xUEH2GS7k2qhRcvxuor0rHwCgcvKEFUnZU0
	cv3FcEP8hKT49qGOak2AGoVKU1Mb6UQ0BIkqd43mirYkKOH8yVwuBm9WvOzTOxQHRD4=
X-Gm-Gg: AZFdTZfnpo9GGZEhKNHcoO7df8upUxrWCCTw07GwB8vRQ20mJxxDF84UZd6AiUyFu0X
	PQ3a+LrNgQCPo5tbX0BuatS9Pw2pKFXR8PkSJlBDPJiaP0GKWHm//4ZNkK00qo4/i1173Ignsvs
	YqcrUwQ/YCiHfEI7RSqo/vwtUC43sx5jGUbVgiQkXKpTUkgqhtgWYhHxmGnzXMIUg67ts6fe7dV
	VNr2ICPj8DH1N/x6ismpy3Qo0WMUJpHADVQIEpjwha0Ih0rUVLh77P9t4lDl406fUu93zFF0rpO
	NDNIEjqCAoSPtJhplsIUKRjNgve+7hbx2GlG2Ni+v+TDm9maGzooXgbqrydNGVNbEcx/V0RSbC4
	PIj4gLMm/BgrUbSfFCJUv1UbPi7G4TEneIde+Qicu4zTrdhObIk6Y1wwbxu5cA8yxCGwghwhUUk
	GE8Lp/jUtEoFTZnIdtnx7pMMSqpSfqy1sI5v19JtPGACBOyqRp49p8FlcbJi2SvCBM6kktr+lx4
	FYrsct2cJtxmDWFu3idAuXBnbgTpwGLGtB5OnhyX0Zhr0cY6bEXg5W+5V8fLIB29HvYs6PLfWAW
	sKuZMqyPTB+vr+xQKefNTLbE+zq+wQWMwtu4nfh8fWPc5+Cufdu4K+Lm9Q==
X-Received: by 2002:a05:6000:2c04:b0:48d:ed0a:e064 with SMTP id ffacd0b85a97d-4e04b781d3amr4128820f8f.24.1796810539908;
        Wed, 09 Dec 2026 02:02:19 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0286718easm5304898f8f.29.2026.12.09.02.02.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:02:19 -0800 (PST)
Message-ID: <11b54a48-6f28-4243-b152-b6dd90f07bae@blackwall.org>
Date: Wed, 9 Dec 2026 12:02:18 +0200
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
Subject: Re: [PATCH net-next] net: bridge: hand the untagged skb back from
 br_allowed_ingress()
To: Dingisoul <dingiso.kernel@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, bridge@lists.linux.dev,
 netdev@vger.kernel.org
References: <20261208205432.4092884-1-dingiso.kernel@gmail.com>
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261208205432.4092884-1-dingiso.kernel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 22:54, Dingisoul wrote:
> __allowed_ingress() calls skb_vlan_untag() for frames that carry an
> in-band VLAN tag. skb_vlan_untag() goes through skb_share_check(), which
> clones a shared skb and consumes the original. However, the caller keeps
> using the original skb, whose reference has already been dropped.
> 
>    BUG: KASAN: slab-use-after-free in sk_skb_reason_drop
>    Write of size 4 at addr ffff888023b21edc by task kpktgend_0/8176
>    Call Trace:
>     sk_skb_reason_drop
>     pktgen_thread_worker
>     kthread
>    Freed by task 8176:
>     kmem_cache_free
>     dummy_xmit
>     dev_hard_start_xmit
>     __dev_queue_xmit
>     br_dev_queue_push_xmit
>     br_forward_finish
>     __br_forward
>     br_flood
>     br_dev_xmit
>     dev_hard_start_xmit
>     __dev_queue_xmit
>     pktgen_thread_worker
> 
> Pass the skb by reference through br_allowed_ingress() and
> __allowed_ingress().
> 
> Tested on net-next with the reproducer from the report linked below.
> 
> Fixes: 12464bb8de02 ("bridge: Fix inabillity to retrieve vlan tags when tx offload is disabled")
> Link: https://lore.kernel.org/all/20261208004820.3727920-1-dingiso.kernel@gmail.com/
> Signed-off-by: Dingisoul <dingiso.kernel@gmail.com>
> ---
>   net/bridge/br_device.c  |  2 +-
>   net/bridge/br_input.c   |  2 +-
>   net/bridge/br_private.h |  4 ++--
>   net/bridge/br_vlan.c    | 10 ++++++----
>   4 files changed, 10 insertions(+), 8 deletions(-)
> 

The patch looks good, the trace in the commit message is useless in this form.
Also the sign off should use your full name, I'm not sure if just one name is
enough.

For the patch
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>

Thanks,
  Nik

