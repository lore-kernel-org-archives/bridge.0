Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879469;
	b=1w7jCyUi4ewzJaF6od7iIHVtmW0ut7SoNB39Xy29Lv2dxLgdFDL5pN0t39D4eJt/2eIY
	 H9cljKgBHnAROQ5D2dVq0IRJ0iSnEv2V7b+jJIWWPcvnh3At6Q8jhjCJotjbdRV93frDD
	 87cl20ENs0mm2n2rR4SMikOLXE0aatnNlvelEwSLSU0fPFDBz5RgGtzttoFEXHKMi7JWF
	 abZWKxet7oizXsp9akbhrx9zGlvDXgaU0gUEViaed3lHxUWZjkw52kPKMlO17maueFqXF
	 2LwOm9IS8F66lW8X3Zqfs80VKR3LHgbC4Ge0baaaXV2d4OryOz0MaLryrJkfVRIXkZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1u+2ysDJjDW5JlTkl9dYuPHJtj+0G+o83jBMo4ltirM=;
	b=TKvFHvrQDkTnav092rw3kLgsGnuXVnkMckwTbCGywuXt/p5WvUkeTzYLYuJZUb3vo4rN
	 Wc+aeicTT82KwdOd7KP67kkappOdxq33wlhNN/KNP1VStH4DeUsiBALIATEUhl8Sxs3oi
	 FQhvfCmgwU/i22b3ZH63r9Z1hXq5R1iEYJtYbp0mqCfo8h/aQQ6i/mzOQ5JoDgRaT3vfU
	 VHGpP99pc6JPnNbPxqCD4mDoJzgauULz+OomOUaTNy2HNX1DwNpo0ijlilOvf3RZ7oDSX
	 HiajslSB8zJBvRJI4VBGqxAvIVvi83nvuJUqamz2F94ZTMEJDXn4K6Wji0AyHerMubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="jRYOhZx/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E68606A683
	for <bridge@lists.linux.dev>; Sat,  2 Jan 2027 08:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E68606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=jRYOhZx/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so22997915e9.1
        for <bridge@lists.linux.dev>; Sat, 02 Jan 2027 00:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798879467; x=1799484267; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1u+2ysDJjDW5JlTkl9dYuPHJtj+0G+o83jBMo4ltirM=;
        b=jRYOhZx/HxYXL0lUzjS10l+4JP0JxMFhMN/Pvf6kmdRXAOV3/ibZhwLLQbUdumxkzk
         /YzVfOw6ZHVcPm0tmvjc5zCuKLKLJ2Si8H9YM7Jm+ZKYm8lHi6kXCsqP/36ZMDAq6i8g
         HzHUTFEoqmqegVePGGBB50wDeoEmZNodg0Yhj4io5iJZC8paFTwLA5CvQvTRlbBh+VDY
         z+vVSs9e0i+qFpK+JMlUocnVyorrmf458yDWh0b1iO+WpzM7qLLAy2FBUDAUOVL0nwCS
         qhHQ4RSosPQpHZZ0yB8cWkBYsVtDspMBhry6+bwargwjdE6wNosHMWR+3jiVy2VNWo1n
         o/dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798879467; x=1799484267;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1u+2ysDJjDW5JlTkl9dYuPHJtj+0G+o83jBMo4ltirM=;
        b=xeBi5oZJpeRQmVHbJf6FRbzj6Q5wYNx2/ul61CnQ4VHvS9amRAHf0n13CiJN2GRDad
         MMsWwy5J9iPXwsKT/i7kfcpMQzd60Mz4XsWATB1fPiZLICh0xGegSEACkonM0I4peKfp
         zsDaAAQPwCkmFLpD6C3RpZm3wT/8weTe8awy+HziBl16LqJUydpC5aDgVwT371WOzBoA
         EUDWGZj1mYovn254hC9WjcIFzyunQuTUAPcrPCoSYJfIdYTOgMT/6F6XNaADZM9f9ieH
         c2Zfx9raS2/QHiYpmKSaqrqXK2FHUJ1KyqIVxPHwcYbvPVwNlfq+AezlOQo3JtMCBn0j
         I5dQ==
X-Forwarded-Encrypted: i=1; AL+hErE3dzbQon9oBTmUYLVXzlo9RSRxKolS3gsuIOFJzXgBrh3ADxjrM4kgAmJj4R0M2Qgfb3lKHZs=@lists.linux.dev
X-Gm-Message-State: AB4q+uEeJ1ORSIj2iOOP9dzU9LfI4wLYB1qPMwN0FC6q3muweb4CmIDt
	nxXis8SWeicpWuHiWXW4FMW/boZWZBgE/cgCs3TOUC8bm/CWqY+bWIA/zrx/ATXEpaM=
X-Gm-Gg: AZFdTZc3Bg2Ih0lA6L3kCwHPcEYGlXVAjKj+igeHFBjjbAbSk+Akq0L6Ltv5ruWfC/o
	5dHg2NRyWJd4xn28sdV/LBe1LKq8rIHNG1BfvEBtFADLZ1+1tlW+kXZbHVZPnp8ueDuhUlyON9C
	MXZZT4/TDk0tuHTH5QWGOBx4RX/otJnES7z7oMVHk2foTfRRU3smYh9fwdaGhynxkvty8L/GANI
	twAgxf0hwsvcXptCztvXZHcLRleCJS1E4LXyhFAQqZ8aJImARVVHdARFytXcW7USC4BG+uStmjy
	RrYYTeLwJXTpxYYj3H+hc9K5DMt1xGBFM57JiHkluxrFUMRNDXqYX5H1O6VqD/ROUdTkCfZu0df
	PbIjL3dCw0SeRneeRpCEVMtpUI+bnRRvARgIBUCOnO8NQpVhU6O0j5ImeXCiC0YoBJyVc9zSIID
	AZDxC5rABp4wVBBRtYpRMTRK9XMyDjxA7b2UKRfAmjVpdUckeO35/FszUO62wG6JzhMhCjeU1sV
	vzyA1ew1KZKM95OZOq7jgutgm5eFZn54tt9MP+Tm76iq+Xv+cBT0rgZK8m4V9MRbcYp3NrSNL1L
	/+1PQerGLpz6Z+hP4nPAKQpBY4GpiFGzFQhO8k/GTy912k2fLPMYWyyvqQolY2JFYspZi3a7Bey
	NvG2K/MDh+I/hoXJBnVlZQBma
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcf85b852mr525590955e9.2.1798879467085;
        Sat, 02 Jan 2027 00:44:27 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm920337015e9.1.2027.01.02.00.44.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 00:44:26 -0800 (PST)
Message-ID: <e2c29be3-9463-4311-bd82-a55720c1bdcc@blackwall.org>
Date: Sat, 2 Jan 2027 10:44:25 +0200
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
Content-Language: en-US, bg
To: Nima Shirzady <shirzady.1934@gmail.com>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 bridge@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
 <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
 <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
 <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
 <CAPHwvGPzKRy1Rhwb=VTj0gdO72jBB=D11BAF_BmhnvjUrFczLA@mail.gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <CAPHwvGPzKRy1Rhwb=VTj0gdO72jBB=D11BAF_BmhnvjUrFczLA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 31/12/2026 23:13, Nima Shirzady wrote:
> On Fri, Jan 1, 2027 at 12:10 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> Feel free to take it over and finish it.
>> Note that you might have to go with a simpler approach and always take a
>> ref in the beginning. Also there are many special cases (e.g. GRO clearing
>> skb->sk) that need to be carefully taken care of.
> 
> Thanks, I'll take it over. Get well soon.
> 
> I read your series and 7ae215d23c12. The listener ref was dropped on
> purpose to keep bpf_sk_assign() off the refcount path, so always
> taking a ref reverses that.
> The borrow-then-own way has a lot of escapes to cover: the redirect
> and netkit ones in your series, plus act_mirred ingress and egress,
> the forward path, and the GRO/clone/time-wait/syncookie cases. I think
> it's cleaner to just always take the ref so none of them can be
> missed. The cost is one ref on assigned packets, mostly SYNs to a
> shared listener. If you'd rather keep the no-ref fast path, I'll
> extend your borrow-then-own series to the rest instead.
> 
> Which do you prefer? I have a KASAN reproducer for the bridge case to
> test either way.

IMO always take the ref, it's simpler and fixes all paths at once.
Please target bpf-next with all of it, it needs a privileged program, an uncommon
setup where the skb gets queued after the assignment and the socket has to be
closed meanwhile. It will be a harder sell though, you'd have to explain well
all necessary details (the many ingress/egress paths etc) and motivation why we
need it. We'll definitely need more eyes on it :)

Note a few things to take care of:

- Dropping the sk_is_refcounted check in bpf_sk_assign is not enough,
   sock_pfree and skb_steal_sock do the same check on release and will
   leak the ref. Take the sock_pfree_ref patch from my set it also has
   the needed nf_queue and reuseport (inet/inet6_steal_sock) changes.

- It's not only SYNs, every assigned UDP packet will pay for the ref
   too. Please mention it in the commit message and add numbers for a
   SYN flood and for UDP to a single socket.

- Leave UDP early demux alone, it uses sock_pfree without a ref on
   purpose.

- bpf_sk_assign_tcp_reqsk borrows the listener through rsk_listener, so
   it needs a separate fix.

- GRO clears skb->sk without calling the destructor so that probably has to be
   handled before the skb enters GRO, please don't add checks to the GRO
   core. gro_cells is already fixed by 7a3ee12c2009 and veth is fine
   because of skb_prepare_for_gro, netdevsim still needs to call it though.

- It would be nice to keep local delivery fast, maybe you can try a
   no ref path as a separate patch on top: borrow the socket only if the
   skb goes straight from tc ingress to the local stack on the same
   dev (e.g. no rx_handler, netfilter ingress hook or vlan tag) and
   take the ref otherwise. I think it can be decided in bpf_sk_assign so
   other packets don't pay for it, but I haven't tried it and there are
   probably more cases to handle (act_mirred, gro_cells, xfrm?). If it
   gets too complex just leave it out.

Also check that the sockets actually get freed after close, for both
TCP/UDP, with and without reuseport.

Thanks,
  Nik
