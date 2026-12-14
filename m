Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244108;
	b=zWmpc/Wli9ySbqNz3GQ3Y60rB/d/lJRXvRe+H5EcjlIh0ElZoeYc2ycGXTvrrHa/tyWy
	 rtkkYt1rQVirP9t8KuF1j8XZF8lsHdSvW8mo5B7ds42H/uhCLKijv4nD2TjllwkAFPSun
	 eTYEV0WJmDp5ycEafG1f626+yTteQFUL8qjM4tGlJGaa+Pqj/9QWg7VTCJDKOfZJJmSrc
	 a8tf99e4Nfobmuv5Ne3dqONdsHd6eajVxLwftSPi/rMyKaX15L5pfz4YRF0gfLbLFjKNa
	 5sorYes7imxkBVhEkaO4x1lxe6QEgeRwDn9S0JVZL9DtK7/u1mNoInMeklskDKiGc2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2WWQZ960PkcWkEtauMV3MDjrN0RmcBfpvhn82vA0QUY=;
	b=P/y4nsNZWUw1C2gDmTnWDsHkMlqLVklRv6AiN7D9lI8Td/vh1yAu30RHiJqXjRFmHVeB
	 3JNCgEpbSHG7vAnk+Jgn1UVhqf4vf77LCxX1RZQZQ0yBO5bbCIZbogGEDTTs14dDEYgik
	 didhU2kDal1rEUoYOUaAaZXTkfqwo988Tr+goRGbPnNCFz0SFFzv2zgcqFFcRv9nrNcJg
	 DRwT2Qpex1bxaYNx3bNxVpyjvKj9I1UBiFDDh+gsHP+A4YPpi8ashzbpP42ldpCxR8GJl
	 11AiuFzOfaBwQezVSfpZ2RyMai6rlEE7wHC3cADQLv0nkY4KzjnON6ivDWXAAD2r8MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=BH8oy4xH;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E4A606A329
	for <bridge@lists.linux.dev>; Mon, 14 Dec 2026 10:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E4A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=BH8oy4xH
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2231001f8f.1
        for <bridge@lists.linux.dev>; Mon, 14 Dec 2026 02:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797244106; x=1797848906; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2WWQZ960PkcWkEtauMV3MDjrN0RmcBfpvhn82vA0QUY=;
        b=BH8oy4xHrlod0iuF0gIAXzEwkEPXEzemsWVmgXp4ae5N/eg+334/oZape0/SkgZUbu
         P62q0Hg55iATOXUFlUK13zGs+PsNF4TssvpVATHBuGGk3M1EgkCS/yAxkUrLgLrWz4TY
         uYZ/p2sIWAKVoPPxmwVZu36UlSeyFvP96ze6etd8DX3VH3x4z3e98ODY3cFltUUVr9KV
         /xxaG8DwzqNsZ8OSOO6z1HPopY5I8spxFEuz/8xe/1v2JFBAA6lK4BPLN7MFw/dAmecv
         LjcyVX9B1MIkr8DjLBpmz/zFkymuvtGjsdeeYAoiwJ9A8F/TrItAEOVuMu08+K8a6OOK
         RlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244106; x=1797848906;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WWQZ960PkcWkEtauMV3MDjrN0RmcBfpvhn82vA0QUY=;
        b=RHh9OddJFv5pHRsLa8vGnDDkkLFLrpPUhJV1fDXT5VtK8HJ06OYshMy0ye4Bc8pIPc
         PM9ji6P1r+xq5tR2Ak95MgO+QCN8i8vAwwcSRgDi37+iDYqhQLZ3D2/VInWk2ZLtzeoj
         +ziRgL7gao15Vaxh8JOl4IrZIevc8GjAdbkROu+e4FMe8q4jBQb1fkXTYEmHFbyYcIlj
         FDv7P0TL5+Ud+n6mS+qntyrn21e/2UbiFgZ8gNzOTUoHwtByfqXv2N6aDmXbwFxrUpBw
         461+LptgR3HpvN1N/hO3D0veWpHkdExY/iqZzbH5gQ6W6K7cYkQ2dCTaK5OQn6SU7oGC
         ikbA==
X-Forwarded-Encrypted: i=1; AL+hErHuIF/Z0bE7BsS8on78G93fgiijQlDHpf1Sf1Vc245s4FgY3wlCIpc8/BjaX9S3osqRTs2KDPY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFlf0n+PeNvpkL5JBAt4Fhy3jSehgj4ob+NNLAhGAkZnw1TmWAr
	mNju8xMSmeY6UIigl0dXiCAt+AZfJVQnKex7CvJrSEXU4HLxw3WLy59WwHqMyQggo+Q=
X-Gm-Gg: AZFdTZcbjGxZquUBsI5n3iEtVJkhPbQe1Tcdeh8/bJbwsCaOz98olRXT2+NpoLYwkwc
	2Fkf58qMDuXGERipmxS8u1BgTdWtFdAlOBriRXHb7UvAyQq/wHvDU1Q8k/P8w21z9506aMW2dhY
	msx4+B85sbaADbH0txa3XY1c6dg/LMCgjn1wodNX+JllWTRVbtIOpesfjMZCKmDxAHoUN6C1p7K
	kfD+HhE+TvN8W2fW7LlHF3BaJE46VgKPTz75bSZX/MabG7DHGFOqn/VHVqOOsXrhC8Xc+E1OtzW
	LUEWKKkL3mazxyVer6h7c9hxoKu2l/YyaTHXTlD2MggoJKu2wls7kCqqASXg88VF/uUtQVKdyta
	HdAAPvloFlxN0LIobNs0iQsNvZCeJif+jhLvInLJ/JBqS4pNcZkCIStUozIr08SxENX2EuO3iPG
	Ql7NucxL5LwrP9aJ+4n/NQHHehv+ohuwF/f81wGVex5cnZJF5Ez1cnfYRkC2VGR9zN7tq5Wv7dr
	OzNv3cCfW7YFboGIoELxrKkYVB6W7RRAaw8wrDba3YZzsq5t4MR27IkOxd18cqkSWya0+XAyhOs
	GEZn9uruhyjBC3rH2X7AEDemBOKD/dn8GqMuMHRshTGr0TOhLKnhAaDjg7g=
X-Received: by 2002:a05:6000:1aca:b0:48e:5d33:da5c with SMTP id ffacd0b85a97d-4e557100470mr10205419f8f.1.1797244106390;
        Mon, 14 Dec 2026 02:28:26 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e646d48d00sm9256548f8f.0.2026.12.14.02.28.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:28:25 -0800 (PST)
Message-ID: <f407db7b-8702-4665-aa7e-a94f32a0c349@blackwall.org>
Date: Mon, 14 Dec 2026 12:28:24 +0200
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
Subject: Re: [PATCH net-next v2 3/3] net: dsa: count the MDB entries of user
 ports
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
 <20261211-mdb-pair-v2-3-fff1f724b311@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261211-mdb-pair-v2-3-fff1f724b311@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 19:18, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> IP groups that map to the same MAC address reach a port as additions of
> the same MDB entry, one for each group. DSA counts the entries of CPU and
> DSA ports, but passes those of user ports straight to the driver, so the
> deletion of one group removes the entry from the port while another
> group still needs it, and the switch stops forwarding that group there.
> 
> Count the entries of user ports too. The bridge notifies switchdev of
> each group joined and left, and replays them all when a port joins or
> leaves, so the additions and deletions pair up. An entry whose addition
> the driver refused is not counted, and its deletion on a user port
> returns -EOPNOTSUPP, as it is not offloaded there. An entry the driver
> fails to delete from a user port is dropped all the same: the bridge
> does not retry the deletion, and the entry kept would hide later
> additions from the driver.
> 
> For the same reason, a user port leaving a bridge deletes what is left
> of its entries there. The deletions the bridge replays do not cover an
> addition that the switchdev deferred queue delivers after them, and an
> addition replay that failed partway is not undone.
> 
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>   Documentation/networking/dsa/dsa.rst |  4 ++-
>   include/net/dsa.h                    |  5 +--
>   net/dsa/port.c                       |  1 +
>   net/dsa/switch.c                     | 65 ++++++++++++++++++++++++++----------
>   net/dsa/switch.h                     |  2 ++
>   net/dsa/trace.h                      | 18 +++++-----
>   6 files changed, 65 insertions(+), 30 deletions(-)


The alias bug remains if the first ADD fails and a second group with
the same MAC/VID succeeds. I reproduced this with dsa_loop by deleting
the first group removed the driver's entry while the second still
reported offload. Replay can also undercount when one queued ADD
suppresses two groups sharing a MAC/VID. mlxsw's existing mac/fid accounting
has the same ambiguity. Also skipping DEL for an untracked key introduces a
cleanup regression.

The flush also runs after BRIDGE_LEAVE on join rollback, please flush before
the driver leaves and account for shared-port references accepted during partial replay.
  
Two smaller points - reverse-order teardown can be quadratic under
rtnl (also flagged by Sashiko) and the dsa_mdb_del_not_found comment
should also cover a user port DEL after a failed ADD.

