Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243495;
	b=vUK4yWx+q3vGvqwtAca76OfVmJTwoy4+TzsWiaMmnzAX1r5PAacywGfC5i4zi8h+SNqR
	 9IJxdHSCZVSyMEONVx/yKvZQHPylYKd6EVbzJ2PHVEGG16eqwVdQrBAJ9Hat21y4eAX22
	 47yYd7cOEiLz91Wc8xxdAdNmF4EkSPGXikhziE7kcnI1VAKpmdkJwSfcXsTzDOtwhJlr2
	 eAQJ493a9AT4fKRgDA3o8FqapIE3YAGopbdIMtlcG3HyvcFoS4p8qQvpygGKzchkVp8FH
	 /yodRWBlnlpQw7ka9UyamQZt09OKPvsJIwKmJBOLWZqA8mHgWZDXJ/+Xv+wgDl1AB7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D81MUROCRuypBmxz8Q6k+xx+mELgQDBopD+fKxcqyT8=;
	b=3wGFgnia3QCLpf28SrfIOLCnhCgv56WS3mnJTDI+xo4qZviM9I3wv9kicoRLoDTM2dBP
	 uU7KZRdSGuddC8oFWCkrcffxhAW10Fq1oyL47O3bdPE8rjcGUijBnkMvs77pWYbkxhnD5
	 7IbLZUYtVqcHF+ZD22F4bDvlTv5wZbc0N9sCAi+JRfPwe+zadypEGXS12JjPuigkIdL86
	 /QMvWLOO2D5cCgvTe3G2LmsofhOFhrR/5w/2qhVQffBnmO7X7pEhKO2YffDtB7k+3RMlV
	 kZRMv8AzBJswLCLTzWY8NPz6EwJv0T54OfFehNzbuXsVGXFLgwZGiAI87BwTFxDatqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="Dlqp+r/R";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24138606A329
	for <bridge@lists.linux.dev>; Mon, 14 Dec 2026 10:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24138606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Dlqp+r/R
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2667409f8f.1
        for <bridge@lists.linux.dev>; Mon, 14 Dec 2026 02:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797243493; x=1797848293; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D81MUROCRuypBmxz8Q6k+xx+mELgQDBopD+fKxcqyT8=;
        b=Dlqp+r/RNKDiEZVS53xSfYeTG/hgvpKxW525ldGyKjWXONPd45QBJmM5O+3ahRZZdG
         Dkb38CPwWvfM4gwAdx8OM+nNp2KD/XIJ95oGS+/bBussa8rwKo6ahlv1WTTx6APL2VEQ
         1mxyt8OaPM7EScr4dW3/FF07sF1OZ27erASO5QqkwLsvipyvtcMEbD8K8JAz4uDDHns8
         e9xTOXiPTc2XwSyls7QJdL7gPKX5rLUFLqmsQXiPtd9inuLJ/iDrxv+amjKbI8hmJimK
         QHjTwdcUBxWDtO9hJjPF8KkpA1lZST7/tn3SYMF6Qh5vw0iaXFnWu6U3vQVjFFrgK5hP
         45Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243493; x=1797848293;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D81MUROCRuypBmxz8Q6k+xx+mELgQDBopD+fKxcqyT8=;
        b=xg2WmI2/vbjzlKKesvgTCqIRNwz4jFpqC/fwfElSNoqTtGmyX4awVfCyJU+ReZbsp3
         f4aK7yQynessdnhtkOcQLyL115Ty+h0dKJA23uzq0GC8jhY5LcNNAXEbc5k/DatmSkwi
         09D7ptcUksZwX1qiZrT0/3Wnx1RLjVJeqH9fGdeWp0JaU+kDyarQSg1uCxQqCAB1ZRbn
         3Pqi4fehhvUzOPrAAzmubNnFW6eafxkOg1iwBtiTer67WwaIGQu3pnDqtFzkaZG0xMPt
         HejvkddsiUdXMKna8zVIKJh30WwCucZi6VMCKWKP5zwpR3jrfYjD7rs3C23G/tbwhv0J
         4Zlw==
X-Forwarded-Encrypted: i=1; AL+hErFSRxPM3TKkdIMQ78P9k66IbLirGJUG2NtJ+xCEz+QJ2UwJ4Cq7/j24+dcFRDo0+HemoRJHxRA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHIUw3u1sCctOeG74zFxhxtHSONZdQ8d/6Q55AHVjb1bk2/yECO
	FB71/v8KuxuJx6O22npXQ/a9q/C89WYgk+/ujAH7eMJ0hPB862ZB15k6e9PNo9d8nd0=
X-Gm-Gg: AZFdTZfykdqVvF8v37B9RFKpRyt3qpsRXjHSZ//3xAmbzZCY5dffZOFgyyeYfdWUgXi
	PIG2yJ4zk3I+YSL75BCD7E8Bqr32yTHtQw95fTBMZ5J04wuB9h8TwO5xOhhid2YKM8MLqTn8TO3
	Ud79BVsnKASroNBZiZpEZZCzGEgUIyRFOYTDTkOPBg3c2rFUDfvpO+uGILPwR5lE7zTnqmS9KSy
	veex1TuHiDay1Gr6+a6bn/eQP0w1voL+RdEVp23YCeiJRhZPt++gb55k2yPGC0+CYN1mM8Zn3Bj
	J2VxmwWhPLVT2Hd6YMt+ns5grAdnLl8O1ql+lWRytDkj8LyMq50SP9rTyOrD6S7Y6QNcbGJ4bXQ
	ddnpumlsdhZ1wkNN1BkBuB6Wt3LVt6PAphXb4MsVuHhnvNBhZgPWkW/bAWjgH2b6iJ1EoslbIIg
	jajxpeuoWhcKPLDexTm45zv0hTxRtPj25/WZPu8huxkDCrtMXyXIvYupch6rfeFegyFOhk5OMkj
	mLMdQhHdci1k6bD2YM0gE/etsVnYRx2X4J5Lyt7Cvxlvc73Y7LpXClk0T7x2PUJl1C+w1Oe+cMw
	7Bb4NwJ7WsNUZP2qT4lqgJPY7Gvm2Bf9smpnOg77Sxck4JzLvLlSYemIQWI=
X-Received: by 2002:a05:6000:2f86:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e55a7d9490mr8641607f8f.35.1797243493272;
        Mon, 14 Dec 2026 02:18:13 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093e1sm8500751f8f.20.2026.12.14.02.18.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:18:12 -0800 (PST)
Message-ID: <a93fe25a-e455-4a31-af17-cee167cad4a8@blackwall.org>
Date: Mon, 14 Dec 2026 12:18:11 +0200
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
Subject: Re: [PATCH net-next v2 1/3] net: bridge: mdb: notify switchdev only
 when a group is joined or left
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
 <20261211-mdb-pair-v2-1-fff1f724b311@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261211-mdb-pair-v2-1-fff1f724b311@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/12/2026 19:18, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> The bridge notifies switchdev of a port group not only when it is created,
> but also when it changes: on a replace, when an IGMPv3 or MLDv2 report
> changes its sources or filter mode, when its group timer turns it to
> INCLUDE and when its (S, G) entry is blocked or unblocked. A host join
> that is replaced through netlink is notified again too. Each of these
> reaches the driver as one more addition of the same MAC address and VID,
> while the deletion comes once.
> 
> So the additions and the deletions do not pair up, and nothing can count
> them. DSA counts the MDB entries of CPU and DSA ports, and an entry added
> more often than deleted stays there for good. A driver whose multicast
> entries are keyed by MAC address and VID cannot count either, and when
> two IP groups share a MAC address on a port, the deletion of one of them
> removes the port from the entry the other still needs.
> 
> The MDB object has only the MAC address and the VID, so the changes do
> not concern switchdev. Notify it only when the host or a port joins or
> leaves a group, and send the changes to user space alone, as is already
> done for the offload flags. A replace does not add the entry again, so
> keep the offload flags it had: user space gets them with the replace, and
> an entry whose offload failed stays so until it is added anew.
> 
> Suggested-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
> Link: https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>   net/bridge/br_mdb.c       | 35 ++++++++++++++++++++++++++---------
>   net/bridge/br_multicast.c |  8 ++++----
>   net/bridge/br_private.h   |  4 ++--
>   net/bridge/br_switchdev.c |  2 +-
>   4 files changed, 33 insertions(+), 16 deletions(-)
> 
[snip]

Separating membership notifications from state updates makes sense.
mlxsw already refcounts per-port memberships by mac/fid so duplicate
ADDs matter there too.
Can we keep explicit REPLACE as an offload retry? For example, add a
permanent MDB entry before adding its VLAN to an mlxsw port.
mlxsw_sp_port_mdb_add returns success without programming the entry,
and adding the VLAN doesn't replay it. Today REPLACE after the VLAN
add installs the entry. With this patch REPLACE only notifies
userspace. Retrying only entries marked OFFLOAD_FAILED misses this
case because the first ADD returned success. A retry should reuse the
existing membership without taking another reference.

Input from other swdev folks would be helpful.

Cheers,
  Nik


