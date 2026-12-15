Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325872;
	b=gsqkMicALBjZ1rK92et/VKMevB9YBpGmnNsg9BDW7vYvxABoymDLvO4aB9V0TA/1Yre0
	 TDvFWg9tRejGNwp8OdubMmkqBq7YWicaYuTjCC1/yoOrW4fpBzTWld6LQmmA34u1fa/0b
	 Ar2vOq10GpzURwF7dEszAaVH1Q5y5NGnGIlrJLeEUK6Q2Ozn2PTp9S9WPu5YC9iVXXZM7
	 uyZjfMfoqBzWO2Qe3oVJz8nZRHSnysVUXXRvfO9uvmKhqm9fD31iQ2+Oiptv1qdao/D8l
	 xhhK7pvKHKLSafflK/j/I0HJ3Zhymhz/VvgoXul/WDCv6VSrGSHzTEBFNK7H53iW15Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rFz+AXK6LkhWLU033Q4tN7zmu0AaKXhfn/lOnBZY6zw=;
	b=twRRDFBffvPi2n2r1AI1kSa1pgLjlr4jU5asr/dBVOyEqgDNy1TmxS1nN+RbUU3OZl93
	 pTOiQayMUYUtRiMgFVm1DgWMk+ngSVIlueoZO64qn0eBjOI6ma48kEn32PFdV52EQB3wX
	 WwlnyLJjK07+cadK95A6qZe9GR5DXJEL2RtDTT3tDUDCch0ON4Fir0gOcLFsik1fegy0s
	 sthoM8DXpKIJog1tcbet6BNIJqis0f1RJmrHmalGmOyTO4yTHqBvJRA73uYrYYEBKLRXY
	 g8Lo5wy+y4GJhynDaIMeb4Sxg2yfsA61ruLwwzD11TmyfJHxWwVtgZYmY1Wex8VOWNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VFQ9wOLi;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E701F606A324
	for <bridge@lists.linux.dev>; Tue, 15 Dec 2026 09:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E701F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VFQ9wOLi
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso584863f8f.1
        for <bridge@lists.linux.dev>; Tue, 15 Dec 2026 01:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797325870; x=1797930670; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rFz+AXK6LkhWLU033Q4tN7zmu0AaKXhfn/lOnBZY6zw=;
        b=VFQ9wOLiVBFOkNt+gnuGy8oLTpscUpghyhocGNu/ikUMNSs4n8ARck9mlrKtNpJDw8
         QI4AUbH5qUBBN9fOfkPDFCunSyojrn4wld702IUMZY5+VblnjGiL54BwoX0LwPU48wxm
         vapkHA5K8w1+8yCQ8klElmkyOgZy+bHqkcHIpXBD7UQcBM5gbxGIBlNarKrGq1nbcEUW
         fq0WA8E+GJG7o8Fbpq2VPxw62qxbpqGWOqqhX7uvdGFmYhQrV7WwyWmp9kvyEPXlbrAo
         WF+PNNnNWYclZogjSbr49FLPKhKK50hOLwg1O3w4AyN+eTz28qzv+g3KL5Mi+bWn1OQx
         5n+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325870; x=1797930670;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFz+AXK6LkhWLU033Q4tN7zmu0AaKXhfn/lOnBZY6zw=;
        b=y/dpxhiwRRQ1VVYb/hcCfT86S2OYBdoO69KZ0A+Y+nPK4MCfW6QZFvHN5oX0M7YVaA
         9AI0vl0czCafZ1OvmHQn9G/eQmYH++zZ0lXmnfemknOKBad7aS9+Zkmoc+WreUFFTwUM
         fmUgxipfRdDORSd4ExJ9qZ8UxrBz4WdVlnvncfECA9SF1Q00tVtJLn9zWYMqOmiixgUA
         5WbUyhooBlYa0O6gc76T8tDLlQbz5oR8grNMwIAmAsxPA1MwZ24teljitc07ahuruweR
         ZnmmS0Wm3XkPa0s5era1bPDMXrCsKmogJm4eZi0++8+vtdO6ONVB45E/oiF9VKJG7ZgS
         MhDg==
X-Gm-Message-State: AB4q+uEFw5Lu5dGRHezNFAUdcjO4F+fWEqX3PbLedZuFhzkJs991WlwN
	j61wqe80YSYgXCxl0LZGlFZEYLc9oLPUiH0H9I1gS2IaN4MF2RHTBs/GTudXOH/9ojk=
X-Gm-Gg: AZFdTZcz7kwOgHA1EHHj5zOlClKB9r6qiOuciH1wvN+dUz5RQlAP/fInYQkguwhudPE
	MkbooE5c4n3Wo5mp+dpjC6yTtI8LruTynuQvTfpSRNdhA9owKRuCBAy72bNN/ObrL0VGH7exJmb
	94zbsyvDKprHjyWilnXzfg6t+grZ/JDzYihD+YH1VpdLxHJxtQdvRDx890frPHGf00Th4LXPNoO
	aXtP/x3utwTwY8pqaJsWVWHKFjMtjzO+gwoefkYslvu8DblYXqZifqZkDY0h9Ioono0Lc4A2M/A
	j5Pq9ja0IPKWYrtretpAytfcOZq9uzkjbzlFu8gk6nhUpwCNXa/Cn9nfVpsgJxYVawABb7Eoe+v
	uFJYl8Ayc82mShl0+0vItq0WGTMNHqETDVhr4qrl/LUkbqt22X63HBbOvQ9gW6N3UJzXo18MrhI
	b6eJnaGR7lpf4Hr1heuVrTMbMyb9MauOUb6QxcaP6rX8Ym/S0RgIdy1Auyh4uS4jQqlMX7r29Hq
	LymL8hFIT54b0+f357B9TsGIbljn3SVs+JEpwUpVaKD4hUAqnktUSCRVQf74MmMNpWV44n6fjKY
	Q7qFLJPyL+Ps8K6duuzEgUx752nT8Ex+rvCHMJAY6hKz4Q+iYJEAlw8I/hDj
X-Received: by 2002:a05:6000:4b09:b0:4e5:3ff8:841c with SMTP id ffacd0b85a97d-4e906644783mr3576262f8f.31.1797325868705;
        Tue, 15 Dec 2026 01:11:08 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b07sm2229986f8f.19.2026.12.15.01.11.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:11:08 -0800 (PST)
Message-ID: <2c33deaf-a740-47e1-80ff-c175571ec39e@blackwall.org>
Date: Tue, 15 Dec 2026 11:11:07 +0200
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
Subject: Re: [PATCH net] net: bridge: switchdev: replay all MDB deletions of a
 leaving port
Content-Language: en-US, bg
To: admin@wizle.tech, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Florian Fainelli <f.fainelli@gmail.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: bridge@lists.linux.dev, netdev@vger.kernel.org
References: <20261215-mdb-del-replay-v1-1-70a5b248b604@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261215-mdb-del-replay-v1-1-70a5b248b604@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 06:35, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> When a port stops offloading a bridge, br_switchdev_mdb_replay()
> replays the deletion of the port's MDB entries and stops at the first
> one that fails. The entries after it stay with the driver, and nothing
> deletes them later.
> 
> A deletion has nothing to roll back, and the caller ignores the result
> of the deletion replay. Go on with the other deletions after a failure.
> 
> Tested on dsa_loop, given test-only MDB operations whose first deletion
> fails, with three permanent groups on a port and the port then leaving
> the bridge: before, the driver got one deletion for the port and none
> for the host entries of the CPU port; with this, all three for the port
> and both for the CPU port.
> 
> The change, this message and the test were written with an AI coding
> assistant (Claude Opus 5.5), which also ran the test.
> 
> Fixes: 7e8c18586daf ("net: bridge: allow the switchdev replay functions to be called for deletion")
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
> Split out of "net: bridge, dsa: pair the MDB additions and deletions" v2,
> as Nikolay asked in its review:
> https://lore.kernel.org/r/f3c31a1f-b250-47a3-94c4-370bbb49277c@blackwall.org
> 
> Unlike v2 of that series, the MDB is still not replayed with multicast
> snooping disabled; that part goes back to the series.
> ---
>   net/bridge/br_switchdev.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 10f3aea6a1f8..40465d4a800a 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c
> @@ -767,7 +767,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>   		err = br_switchdev_mdb_replay_one(nb, dev,
>   						  SWITCHDEV_OBJ_PORT_MDB(obj),
>   						  action, ctx, extack);
> -		if (err == -EOPNOTSUPP)
> +		/* A deletion has nothing to roll back: go on with the others */
> +		if (err == -EOPNOTSUPP || !adding)
>   			err = 0;
>   		if (err)
>   			goto out_free_mdb;
> 
> ---
> base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
> change-id: 20261215-mdb-del-replay-75b9f55bd6e1
> 
> Best regards,
> --
> Anatoliy Oleinikov <admin@wizle.tech>
> 
> 

Hi,
I said in my review of v2 that continuing after a failed deletion makes
sense, but I missed that the deletion replay does not necessarily match
earlier additions. The additions are skipped while multicast snooping
is disabled and are not replayed when it is enabled again, yet the
deletions are replayed when the port leaves with snooping enabled. In
dsa, host MDB entries are refcounted on the cpu port and shared by all
user ports of the bridge, so a deletion for an entry this port never
added drops another port's ref (and its conduit dev_mc address).

Today the replay stops at the first unmatched deletion that fails
(e.g. with -ENOENT) with this change it keeps going and can drop more
shared references. The additions and deletions need to be paired
first, without replaying additions while snooping is disabled and this
should go together with that. It should target net-next anyway.

Cheers,
   Nik

