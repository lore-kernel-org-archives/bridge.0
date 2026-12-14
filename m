Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244151;
	b=dUAI0KN17NIhnBBT2WI3PV759xRaPdNQQZA/c+mR/QkTtCvM/XHLx+n5NLlEqIj/+oon
	 ad33OIgT/mlX0c0Tr36j2P/yKdVcLjtaDznHi/khg7T6u891fOhwT1vnB4Z8KwZrW+nBU
	 vrnKPKK9RUqT24pa61CR9EKwHTgnvz6k9jV6XCvB8LdRchWtUTcPfSq6nCctSKTQ0Su+0
	 bor9hGlkHLN/Pma1bwSsiuGG+YqYbfIsl6Xr+2rAvXPrxv5XMeK80DL1014SkQCOYlXbH
	 WWvAMcFCZicCyNGzbPV4nCDuFSzMCXFXvkMBWXQOUy7vAqn9yS8mS3tpEKraCvrZeQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:From:
	 To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=q1C5khX+0uHOstktCltRue7FOYWYJ99b38iupthPXb8=;
	b=XHVIQnxGgAr3y4bAAnAQ49sw/PDB0XLpoxbHXFyreolRyVFSUO0O5hNTycIwSGapQEvJ
	 8iDFPsfXhkxBGpd7Kggv5bl6WyHMVWnw+74j5eyJEfVSRYZP3ZpdzUIFt7xiUjO6bEUEm
	 uJcWHnVeT94oK2MUlsOfSKxr4IO+yhLI8DoLsGl8v3wC/YxvwIdyFvITkzYxBCdFVOpVM
	 wiEy4BY2iMzJA4NQERpgLL4+pEWyB46M7rNvqJ326G2U9IAtVY86YoovdXI1GYvbQSp3h
	 prl6iiww2zcSOGldbMfFG42/PrLpcdQPX4Bx+FNtmlNLUn/ttMR8UyVPomwPWp/WvQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K4+Svxzf;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0911D606A327
	for <bridge@lists.linux.dev>; Mon, 14 Dec 2026 10:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0911D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K4+Svxzf
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so26529265e9.1
        for <bridge@lists.linux.dev>; Mon, 14 Dec 2026 02:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797244149; x=1797848949; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1C5khX+0uHOstktCltRue7FOYWYJ99b38iupthPXb8=;
        b=K4+Svxzf1AiyCybeAlSgplQCWawzIjzwvBYJ9m++Q9T7iti2i9grUOJjijSJQ+cVmK
         mITwRsmuObv2LtyRxEjIomquJJbTX/SshZN+RumWrfQ6+lETo3fMB+ed9DD+ZK6TQeRQ
         pBEsDWjQyZUPEd45Hz4pHw41gA9VP5oBfZZtND2IqXMnRn6TTgNKY5+HG6VGC6Drjjtl
         mY6knNA4d2CNZPjL1saJlmGPF6BIZP0zlNpQE0GXMTQ36t5lMRPNI8bafAwwUm942rpp
         6NtKY5TtMptFlWM6MbG5Kd7SleA1O4NGWWLbB4utzEVQEMP9sAsNDE7vqhe2VFFJCt45
         WoGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244149; x=1797848949;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1C5khX+0uHOstktCltRue7FOYWYJ99b38iupthPXb8=;
        b=beyiQLkNEGAl2r+hAFuYL/WxDEF+yxv80GDeA3uUqmw7sLkw6+2aj+WeXiqdXc/KB4
         rOksnFcPdyyYhw8b9lW0mDJVI0GKdRFI0E+qxI6L1e8pw9HEt59kQuWa0+FdilYFxKeE
         y+ibMSMFwJTsyO3+VxBLT4+PQZoAl4pIfgx2uiYW+CM32JAIlxGUuUQtsm+Pn5oM4tH9
         sebei8kZKunXT6APm0MacThHjN2c3OcLkennfw9nw4ZE4ttdPQO/AmtnW2PIoI11xyFE
         wOwSwkKYUZKCm1ZAl9KXA0egNhSaQwmUk+H0MyWVOTRdJ+klx3zFaw1hBnF3w/JOp9C7
         f1sg==
X-Forwarded-Encrypted: i=1; AL+hErH8kkJRC9ZEVGPkdATJiqOTTmSc++r5durdHCyK74719C/Hf5AP64oMfNALLdJOiJcSPUMRWWY=@lists.linux.dev
X-Gm-Message-State: APuU4Z++KKdD6wu1WNMNKrN46S4hNJYqUUaWCuBqeG+UcjyX3aHlKuR8
	VYcpP2jbYiqjcmxNSgxz04n+XVwJQ5cNO5zIRBVb1J9d03RGTTzmpETLPsCENyj7joc=
X-Gm-Gg: AZFdTZfpCxpYDt7dQ/NnXJ6sglLrJpqQ5V/FDDIgU0jTdSwU5ZSz/e/TKxtPbTqtZM0
	oOt/Zfjxka0boubrX14wZhxDnkisRW+0OvUvMx2OlzgEsmNfOXjW/WPNlzks/6jtfq+N8jquySM
	ovSvTJVldCUdzdRTBEt9nLl/ITJbuRTy/EM5xPS0NCbuFq06Eenc15UE043qRtjQ2RprmtU1Ov0
	IFmM2RoMmwndhA8fxv8keSrwknp3XNW0+Rn8qjwB+ibI7evHOso5DVjdePiiPFOXm4HpoxsLmbn
	El3dMq3ohtBSvyjRM3PGgg7NZlVjEZ63ePief/jyA7dVeZffg6OXc1hK9Fnt6/YI+5IRaJf3LPq
	8rmc7M5UPf1eRNT8hp6O8u9Wdyottz38fwjoWuzbS+AZfTFaVR4fbm1Ode6S2QSfliJqWRYwsBQ
	7U6na7WUhjZ6Gpp8m7YiIyjkyN1WMtw35IVKoNmhtWAJ4nNUOqKHd1V2/hRSkIAVkO0eQ/Olj2M
	m3t6Zy+I012mI9m7+ENqUwwLtuqHaiqzPgzKIz+knyUltTLQoI6pCuLds5il72jvTHKQcwuG1JU
	vO242JPB0Nd2W102ICPrcJiXvBsH19rXiqU6FSzpIElwMcER5+FqB3RuFTE=
X-Received: by 2002:a05:600c:310f:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bc368b27afmr91991565e9.31.1797244149420;
        Mon, 14 Dec 2026 02:29:09 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d913fsm9828903f8f.22.2026.12.14.02.29.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:29:08 -0800 (PST)
Message-ID: <f68cf0dc-a0a0-46d7-9994-a9d7bf783609@blackwall.org>
Date: Mon, 14 Dec 2026 12:29:07 +0200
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
Subject: Re: [PATCH net-next v2 0/3] net: bridge, dsa: pair the MDB additions
 and deletions
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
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
 <2adc8805-6dad-4d92-b9ab-6e868768265c@blackwall.org>
In-Reply-To: <2adc8805-6dad-4d92-b9ab-6e868768265c@blackwall.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 14/12/2026 12:05, Nikolay Aleksandrov wrote:
> On 11/12/2026 19:18, Anatoliy Oleinikov via B4 Relay wrote:
>> A switch whose multicast entries are keyed by MAC address and VID cannot
>> tell apart IP groups that share a MAC address: when a port leaves one of
>> them, its driver removes the port from the entry the other group still
>> needs. Answering a review of the lan9645x driver that pointed this out
>> [1], Jens Emil Schulz Østergaard showed that the driver cannot count its
>> way out of it, as the bridge also notifies switchdev of changes to an
>> existing port group, and that the fix belongs in the bridge: either
>> notify switchdev only when a port group is created, or pass the group
>> address in the object. This series takes the first way. The driver went
>> in with a port mask per entry, as most DSA drivers have, and patch 3
>> fixes it along with them.
>>
>> Patch 1 notifies switchdev only when the host or a port joins or leaves
>> a group. This also keeps the counts of DSA's CPU and DSA ports from
>> growing on every change. Patch 2 replays the whole MDB of a port that
>> joins or leaves the bridge, also with snooping disabled, and goes on
>> with the deletions past a failed one. Patch 3 counts the MDB entries of
>> DSA user ports, so that an entry stays on a port until its last group
>> is left, and deletes what is left of them when the port leaves a
>> bridge. A user port's deletion of an entry the driver refused returns
>> -EOPNOTSUPP, which switchdev does not report as a failure, and an entry
>> the driver fails to delete is dropped all the same, as the bridge does
>> not retry.
>>
>> What user space sees changes in one way: the notification of a replace
>> carries the offload flags the entry already had, and a replace no longer
>> retries an offload that failed.
>>
>> The problem showed up on an RTL9301 switch, with the rtl_otto DSA driver
>> of OpenWrt, which is not upstream, and its MDB offload, which is not yet
>> merged there [2]. The series was tested there, backported to 6.18. The
>> port mask of 01:00:5e:01:01:01 in VLAN 3 was read from the switch after
>> each step:
>>
>> - lan25 in 239.1.1.1 and 239.129.1.1, lan26 in 239.129.1.1, then lan25
>>    leaves 239.1.1.1: lan25 stays in the entry and gets 100 of 100
>>    datagrams sent to 239.129.1.1, against 0 of 100 before;
>> - (*, G) and (S, G) on one port: the port stays after the (S, G) is
>>    deleted and goes with the (*, G);
>> - a port group replaced twice, then deleted: the entry goes;
>> - a host join replaced, then deleted: the CPU port goes;
>> - IGMPv3 reports EXCLUDE {}, BLOCK {S}, then TO_IN {}: the entry goes
>>    after the last member queries;
>> - a port in a group leaves the bridge, with snooping enabled and with
>>    it disabled: the entry goes, and after the port is back, a group
>>    joined and left again leaves nothing behind;
>> - the host joins a group, snooping is disabled, a port leaves the
>>    bridge and comes back, snooping is enabled again and the host leaves:
>>    the entry goes, and no failed deletion is logged.
>>
>> These ran on v1. v2 drops v1's patch 3 and makes DSA delete what a port
>> leaves behind; it has not been on the switch yet.
>>
>> In an arm64 VM without KVM, bridge_mdb, bridge_mdb_host, bridge_mdb_max
>> and bridge_mdb_port_down pass with and without the series. In four runs
>> of bridge_igmp and bridge_mld on each kernel, their exclude timeout
>> tests failed every time, and their exclude -> block tests passed once or
>> twice out of four, with and without the series alike, which I put down
>> to the emulation being too slow for their timers. One run on v2 gave the
>> same: the four bridge_mdb tests pass, and bridge_igmp and bridge_mld
>> fail only their exclude timeout and exclude -> block tests.
>>
>> On veth, which reaches switchdev with no driver behind it, a port group
>> added, replaced twice and deleted made 4 additions and 2 deletions
>> before the series and 2 and 2 with it; a host join added, replaced and
>> deleted made 2 and 1, then 1 and 1; and IGMPv3 reports EXCLUDE {},
>> BLOCK {S1} and ALLOW {S2} followed by a deletion made 6 and 3, then 3
>> and 3. v2 makes the same calls.
>>
>> The dropping of an entry in patch 3 came out of a review of the series
>> with an LLM and was not seen at runtime. The deletion of what a port
>> leaves behind was tested on dsa_loop, given MDB operations that return
>> 0 and a bridge knob that skips the deletion replay, both for the test
>> only: with 239.1.1.1 and 239.129.1.1 on lan1, lan1 leaving the bridge
>> deletes 01:00:5e:01:01:01 once, and after lan1 is back, adding
>> 239.1.1.1 reaches the driver. Without the deletion, that addition only
>> raised the count to 3.
>>
>> Four cases stay as they were. The replay skips every group of a port
>> whose MAC address and VID match an addition still in the deferred
>> queue, so a port that joins a LAG already in the bridge can get one
>> addition for two groups. It replays host joins of (S, G) entries, which
>> are never notified, so the CPU port can get more additions than
>> deletions. A replay of additions that fails partway is not undone, and
>> an addition still deferred when a port leaves is delivered after the
>> deletion replay, so the port gets an entry the bridge no longer pairs.
>> Patch 3 deletes such entries from a DSA user port when it leaves the
>> bridge; on the CPU and DSA ports they stay.
>>
>> The analysis, the code, the changelogs and this letter were drafted with
>> Claude Opus 5.5 (Anthropic), which also ran the tests. I reviewed all of
>> it and answer for it.
>>
>> [1] https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/
>> [2] https://github.com/openwrt/openwrt/pull/27138
>>
>> Changes in v2:
>> - Drop v1's patch 3, which processed the deferred switchdev events
>>    before the deletion replay instead of after it: a deletion queued
>>    between that and the MDB scan reached the port only after it had
>>    left, too late for its driver. Sashiko's review pointed this out.
>> - Patch 3: delete what is left of a user port's MDB entries when it
>>    leaves a bridge. Test it on dsa_loop. Update the comments on
>>    dsa_port::mdbs and on the address tracepoints.
>> - Link to v1: https://patch.msgid.link/20261208-mdb-pair-v1-0-eb19e70f21de@wizle.tech
>>
>> ---
>> Anatoliy Oleinikov (3):
>>        net: bridge: mdb: notify switchdev only when a group is joined or left
>>        net: bridge: switchdev: replay the whole MDB of a port
>>        net: dsa: count the MDB entries of user ports
>>
>>   Documentation/networking/dsa/dsa.rst |  4 ++-
>>   include/net/dsa.h                    |  5 +--
>>   net/bridge/br_mdb.c                  | 35 ++++++++++++++-----
>>   net/bridge/br_multicast.c            |  8 ++---
>>   net/bridge/br_private.h              |  4 +--
>>   net/bridge/br_switchdev.c            |  8 ++---
>>   net/dsa/port.c                       |  1 +
>>   net/dsa/switch.c                     | 65 ++++++++++++++++++++++++++----------
>>   net/dsa/switch.h                     |  2 ++
>>   net/dsa/trace.h                      | 18 +++++-----
>>   10 files changed, 100 insertions(+), 50 deletions(-)
>> ---
>> base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
>> change-id: 20261208-mdb-pair-65233035bfbc
>>
>> Best regards,
>> -- 
>> Anatoliy Oleinikov <admin@wizle.tech>
>>
>>
> 
> 
> Hi,
> It took me a while to get to this set, but I have a few notes. I tested a few
> different things using modified dsa_loop just to prove regressions. I will also answer
> to each patch, but in general - I'd keep the notification split in patch 1 and the
> first-add/last-del hardware programming, the refcount needs to track bridge memberships
> that share a MAC/VID. With v2, deleting a group whose ADD failed can consume another
> group's only reference. During replay, one queued ADD can suppress two groups that map
> to the same MAC/VID.
> 
> Maybe the bridge could assign a u64 cookie to each port group or actual host
> join and carry it in the internal switchdev object? Keep it across REPLACE and
> use it for ADD, replay and DEL. If two groups sharing a MAC/VID have cookies 17
> and 18, a queued ADD for 17 only suppresses replay of 17, and a DEL for 17 only
> withdraws that membership. REPLACE could also retry a failed offload without
> taking another reference.
> 
> Most of the accounting would stay in DSA. The bridge would supply the
> cookie and use it for replay deduplication. The userspace API and packet
> forwarding path stay as they are.
> 
> Replay still needs to prevent late ADDs after detach. Failed join also
> needs to unwind accepted operations before the driver tears down the bridge context.
> 
> Cheers,
>   Nik
> 

Note that Sashiko also has flagged some valid problems:
https://sashiko.dev/#/patchset/20261211-mdb-pair-v2-0-fff1f724b311%40wizle.tech


