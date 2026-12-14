Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243941;
	b=Tb3mnmcPu+7///ROKb7J/UEPZ7//C9tMCJKoSoL3i7C8lqCIXTUYgL/mlAzCN4x36Aca
	 b+/Sq5pliqxIscuGDA+IGvlDb4KRfeLpI5mka1ZtlFJM5VnbISSRDLOJTC/roPxo8y3nM
	 eluOD2zFnb88Def+bshNDJiSaaKAWaknsxuUMIBr/x1KDM2mz6jF1d0sSHtf58WMtXUVt
	 FIoVJwYMFdSEw7sNirspypFjAj/fO58CCHRHMNefho2gR8JKKVjzLJQ2TmKmzHOx06THQ
	 iT9H6Z/dUiRvppc5Uu76bJ3kGMcoX/Az10sgICElKu3wwlqnypP+teMNtYzwsGCK+VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UG+6Kz36zst9nlSDRCP0Fbf6lLmQDKza9HiAtWkSXtE=;
	b=S4Bz0gTGHbaoNTTMs2kf2d2FjvQs8wi65ePTn2hXJ0xpj9SUyMoayV1RqQ2UY7z6eSgW
	 5wMzVJ4FIARJMwmwgXO1aw/BG5553H2Aun3KJrUfu6i8hg/BdEUFzy7HW+lfWRUycIUVP
	 ESfVJhwpUftuDxcL7ZftRromE381Qw6ZTk07z0hSahA38+dl8HbnWZxmM00j9qE1tlNR5
	 yznVrBfdCzyLAXZPfXLKYlFrexfLEOaKMaTtnLhiqbZUQK5dHs34TtPJuzVe2FDEUEydX
	 7804ua1I3iLF1UMIPwFn5G1/YlBYNp7VqK8xukU6rNJkBeGCMoChARMK4EKbEuTvgzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aiOplkDW;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E81606A32C
	for <bridge@lists.linux.dev>; Mon, 14 Dec 2026 10:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E81606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aiOplkDW
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2391080f8f.2
        for <bridge@lists.linux.dev>; Mon, 14 Dec 2026 02:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797243939; x=1797848739; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UG+6Kz36zst9nlSDRCP0Fbf6lLmQDKza9HiAtWkSXtE=;
        b=aiOplkDW5NezlaJlaDa/ks5kdcJSTEXA1LXFn2Ytxekjtm5xnOc3HyA1y8mhSmFChY
         +x/6JZ263C96VEFkiRtldFMLprtS48OKhTe61Udf4Z9qyjSMDOwmK16jLOUJlVEo3+wN
         xbwLTO+hU/3qf0HUNtVNaUOkfYcfwpdZAFfoc5MHSLROSV6zoYXuyIDx03KkvNA6dpWT
         GiSuH5+fFphB8LsMQ6SkwIy4HaZVpUsPaSc9xzDmtctoAJTs7Lb7D3MYeJzSimmOPA1l
         FHcDPpYwlegEH44V0vz1b2jWFWf3bMsmZojv4293NXL3a2h4vKetOjspdRsSQ+iaA+yt
         qVHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243939; x=1797848739;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG+6Kz36zst9nlSDRCP0Fbf6lLmQDKza9HiAtWkSXtE=;
        b=JpkmNfLLvES7f8+jubs85Bfp5dLMqRTIal9pH6K8+89l+DQrXeb7GLbyxVDF8qw1ez
         F8w4KYIov34kYA40q/BRkZ11d4YDgRMxhAlAJH+OvnNilYf5WNo3xZXCPP5vOoYKxtbX
         nTensDgILtlYxQSZg0QwNlH8LDmt1dj+OqKa4GsIwRtSUXogFJWrSQ6Y7eM1SVl89n4Y
         iL3JrEe1VJPIBn+Aty+ZlYlfN+KbwTyBNPuRNz2mY6BtmH4GH0qSxZs93G8w+FdlruA3
         4+EiPfLbwvpEV66VA/BxR36kPEHw7u0hBrmLTmC3/+Wo3AtF13Y9qC9jsW9NnodsSzzx
         Yq6A==
X-Forwarded-Encrypted: i=1; AL+hErHgVGYixZYGfwDJOIx4D68chdpKC3800Irr+VamunGiCi5xJs/+8KPMpJ5WKX43E4hTvBflCOc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFv/l50st8w1d9Myfa9GYaMawOxnRvrjzVxxH2fwqEH+naUXl+3
	F60xpGXkv2QMqStJ8tFzoKjJE9tRG5fTKOQbrjQ2YAVzdF+vffaIUvJHmnCy3F/zuG0=
X-Gm-Gg: AZFdTZeJO0sN38Q1C/Atr25OU+KHMPGqWC60MOk7ieB7q2jSK5vTppNLyZS90ht5gM4
	1LjqmMA2Tw2DXzV+ykrmV8qgWas2GlxQ9ZGbHu4uYRLjv0u9/U2zYIIJY6fvXsE0gIKvWU82c7E
	ltHfQGtNBA9QWWIXes6gQqMFiEikMjnSrpQJQPSANpxacLTcGsK/gL1QsZN6mjOFxdelPx6rwy7
	I7ykGQ7s+eT07Gh4RmOlBdFa2b3aEu3MRolwLk0Tzk6XY4eXtYAgkpSrR6LCtGcijDiWgSzrse2
	6VIqOdKIpwHVYKALpU5AXh//5AF4DrBEtRgDokfqLO91bl6S4HVflOq12nvrjJt8x+P1pbxRHUN
	JdA21aaOHvLV9PU81S4ZlIseCCEknxc8+GGP8AnlN/LmAQ7jCdSAA3/VZnmKKjqi5wSRs2VRaBN
	xQnIE44MnEh5xwTuhcVGeP/XNxgP8YvhUUMy/7eKI0OiMnft5mnYQJiENPaeuF4l0LZ6V1i7pV5
	LGqzdxGY9R0PJNdFe6ZmF01qLkOCtpDLfZjGuv7VhzV6yMudTETpoetYQgBqr/DDoHwWUXzILrW
	9XnCXgSMMP4ZTJH8xtuDyLnK67UJMkO90XYzA4Gu6ixS8KALXBRdEX1CMTw=
X-Received: by 2002:a05:6000:288c:b0:491:da8f:7276 with SMTP id ffacd0b85a97d-4e5588f29d4mr8507094f8f.26.1797243938266;
        Mon, 14 Dec 2026 02:25:38 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209b4asm9261402f8f.16.2026.12.14.02.25.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:25:37 -0800 (PST)
Message-ID: <f3c31a1f-b250-47a3-94c4-370bbb49277c@blackwall.org>
Date: Mon, 14 Dec 2026 12:25:36 +0200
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
Subject: Re: [PATCH net-next v2 2/3] net: bridge: switchdev: replay the whole
 MDB of a port
Content-Language: en-US, bg
To: admin@wizle.tech, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?UTF-8?Q?Jens_Emil_Schulz_=C3=98stergaard?=
 <jensemil.schulzostergaard@microchip.com>, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org
References: <20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech>
 <20261211-mdb-pair-v2-2-fff1f724b311@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261211-mdb-pair-v2-2-fff1f724b311@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 19:18, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> The replay of the MDB of a port that starts or stops offloading the
> bridge does not run while multicast snooping is disabled, and the replay
> of the deletions stops at the first one that fails. Disabling snooping
> deletes the port groups that are not permanent, but leaves the permanent
> ones and the host joins in switchdev, and a host leave later reaches all
> ports of the bridge. So a port that joins with snooping disabled misses
> additions, and a port that leaves keeps entries that its driver was
> given.
> 
> Replay the MDB also with snooping disabled. There is nothing to roll
> back on a deletion, so go on past the ones that fail.
> 
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>   net/bridge/br_switchdev.c | 6 ++----
>   1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 908f11c98a36..b9f653173a02 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c
> @@ -715,9 +715,6 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>   
>   	br = netdev_priv(br_dev);
>   
> -	if (!br_opt_get(br, BROPT_MULTICAST_ENABLED))
> -		return 0;
> -
>   	if (adding)
>   		action = SWITCHDEV_PORT_OBJ_ADD;
>   	else
> @@ -767,7 +764,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>   		err = br_switchdev_mdb_replay_one(nb, dev,
>   						  SWITCHDEV_OBJ_PORT_MDB(obj),
>   						  action, ctx, extack);
> -		if (err == -EOPNOTSUPP)
> +		/* A deletion has nothing to roll back, so go on with the others */
> +		if (err == -EOPNOTSUPP || !adding)
>   			err = 0;
>   		if (err)
>   			goto out_free_mdb;
> 

Continuing after a failed DEL makes sense. With an injected failure
on the first of two callbacks, base attempted one DEL and v2
attempted both, but please split the teardown fix from ADD replay
with snooping disabled. On lan966x a port joining an already bridged
LAG can reinstall entries that disabling snooping cleared from hardware.
That can restrict traffic that should flood.

Checked also mlxsw, and it keeps the MAC lookup entry out of hardware while snooping is
disabled but replay still allocates a multicast ID for a new key and updates the
replication table. A failure there can now reject a port joining a bridged LAG
where base skipped MDB replay. Normal mlxsw detach already flushes MDB state
during vlan/fid teardown.

