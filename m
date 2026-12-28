Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471102;
	b=LeQA/poqHA96cbpgwB49qeH6hJm7LO4Hh0PMN8bWj0P/USA1i4PDlP6Ue2eWjXTxJNeL
	 48ShAWQ7AfZ6eztONhggua22vmGKLmhpCnzkDyibhbqMudhY4PppA3wjbAc5Ao/DETxW/
	 79cIUCnxRusfStlUzWNdEG10eAAwvb5pgVqbi3bjh+n7/3c5TkEqGTGxCIoIh0GgDsEam
	 2pA95WEaeHxYIfL52bDf4QeppyG7mhY91/l8ee7QEOK2hPCswajyfl1CW+Diew0TohJnn
	 /ZH8SsY25dqITwHXq5wYD6KADx+JwhJXQRF0OnEiGqfrrmlcfw/W7h6yCnPtl3/Wf7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UxIQsd1TQYxKiQQk45zU5HO8GuGcqqcoTJb4+7Y1j0w=;
	b=e6Ut708KY3Dtb0pU/M8HpSX/sdYSF/Y2Bh2ZijRQAc+LomnYN3RMreAJQmOvZpOrko6O
	 pytfZozwj7FtD06DNJtCafn5yGiBvV55byRPB38LchHMsbW7jPnhTHWyUzLeq8QH6PGyW
	 8T2xw4rurCgNDo/ANOFJ4z5QReM4UGlJpXpEAQDwIKaE5E7BI+/Jz109ody5n5OGHvfVQ
	 CT4wZ913NCnnMiwdr773CROC/K7vrjv0uMTktzYwa7J2rolCOKIs2JKhyj73cVII7i9Kv
	 uIfreZgKsRXbmnX1S0dbEFgcBtIEV4DyhYlALhwpRGlk16MwRHFKEl9xjJkCXFTDsVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=YAvPQ8j0;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B79606A683
	for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 15:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B79606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=YAvPQ8j0
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef23c94113so3424340f8f.1
        for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 07:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798471100; x=1799075900; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UxIQsd1TQYxKiQQk45zU5HO8GuGcqqcoTJb4+7Y1j0w=;
        b=YAvPQ8j0IVu7jZ8+TLmYYa47fa9t6TyK6gcs2Si7Zi+khichudi/cw8C8rpUAUsEiW
         cZ+69+IrjNKb/XaH2vgvgPJntPcAdKA1idOUnEROPz9VcJXTO7m3E/5C3Vh2YfUcrpJ2
         BG4TIUNgSx/ygp9sTtrm4r6IsVw/WmTXLauBK0zeCWQjOm4sCL/acC/RocmLl7/0sr5A
         R88qzLoGS9k8fZzonHdVFRrjbvyO8noae2bu8p3yWOh54z6HinFC6cKxwhmV5WGnrlN7
         ylBN3tz95K0Bcl8h2+AUrjQGIbkWXGd0rbR2EOFopxLA3uQWic2t2Ahbx+cpGY+K/nZD
         oM/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471100; x=1799075900;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UxIQsd1TQYxKiQQk45zU5HO8GuGcqqcoTJb4+7Y1j0w=;
        b=PsEI8mwNgOQOPNK4r46elOdgS3kF7f78E2C+SdO9iioIiCLw+kwWr5hz1w3YSAqorZ
         vGntrTv+zl8wqBFQnIuRniyE4g00B0lBK18JrnFRu45owrfRk/DU9t9O8txFNFMgtn6Y
         NoTUkoXWFBI+ixFpyvo2iVZPg0BVbqi6UyBpUcmGlVH4xbhPJjwa1RR0h4dCUixnrbb1
         mhgQLRLm0oGgdgftEvEx8MmwGI+93UicGqbH2lCr9yH8cK6rXEaBHZR5QYOuB/qGzCeQ
         xrexaUw8TxeUxP2mwNXIoj8fE/BYztRC3oVfotnZAcNx+aZDw2dKIXOy/3Cf9oJJB57b
         zLjw==
X-Gm-Message-State: AB4q+uGOv0HM49yhwBbrtKM5FnAkbbFY/IykXlpWb2Gv/K3XxXjG37PP
	5oEE/nBNPUBfRkz9+uAzEQE5LTI/FlEOJC+Cox7RrPUglx+2aMXrcsFIhi5Q+B95aIE=
X-Gm-Gg: AZFdTZeBVWWrqN9KxoAwenm1QYdgpj5YsKlgM0sDcP2XQAfs6kFxErYNDkRIPhgIwi9
	RsJAgE3okfpoTWRwq1yL5Hd1Pik1BMbGO3xDMIiYlfg2qCOPLBC1mb2CW07CTgsmPZw0oIYwoQI
	99hkJcv4bRFMoP79/3EPKt8+7K65AP0dGMJRgKk14IucTY5egMaCIFLTn6xIsmzOdHKQp3EmfXb
	3veN5ZnVnKq6aXSr7yjoEeFzzwXO+dpUFGqOK1uS0mDofH34uMG/sqokV+FMhkT8kU+/Y+W1YG4
	rj6hr7x8CWAcmsA1cpb8ZiUdVXK9vplzYwc7prZx3XUrAdCLJI+/xSXksnu8Yns6HsNekdy1WYb
	ChU7WDWzPvyEiWkJL2QFDoLBSZxXqj3HKL1jBcM/7ljKnBDwf+jKNWk62rL+LeqXrcN7KbSde/E
	CLQwLhTagrMpVbxgaemTtduXSAeo+kPAH4uRbtwSdICshl/SzOA68Jc+/ze+cY7RAwIqki5kNcV
	L3YS/Tz9nOXLYP1J5U0hUXtCAULqTcZx4Ki593dBq+D1/xNLnX8rWoThg3Zxmw1ewUbyFSdjvSF
	S/mqhEpfpJ6Kv6S0M9p+WfxYckv5qWi5D6Za+4UQNZFdcbz9zfIu10w=
X-Received: by 2002:a05:6000:2911:b0:4f0:d6d7:ef9a with SMTP id ffacd0b85a97d-4f0d6d7f2a6mr35424738f8f.12.1798471100034;
        Mon, 28 Dec 2026 07:18:20 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm63197932f8f.56.2026.12.28.07.18.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 07:18:19 -0800 (PST)
Message-ID: <e1f905b1-bf12-4897-9158-ff205bdcb3f8@blackwall.org>
Date: Mon, 28 Dec 2026 17:18:17 +0200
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
Subject: Re: [PATCH net-next v3 0/4] net: bridge, dsa: track MDB memberships
 by cookie
To: admin@wizle.tech, Jiri Pirko <jiri@resnulli.us>,
 Ivan Vecera <ivecera@redhat.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org
Cc: bridge@lists.linux.dev, linux-doc@vger.kernel.org,
 =?UTF-8?Q?Jens_Emil_Schulz_=C3=98stergaard?=
 <jensemil.schulzostergaard@microchip.com>
References: <20261227-mdb-pair-v3-0-689979a9b9e6@wizle.tech>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261227-mdb-pair-v3-0-689979a9b9e6@wizle.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/27/26 12:12, Anatoliy Oleinikov via B4 Relay wrote:
> A switch whose multicast entries are keyed by MAC address and VID cannot
> tell apart IP groups that share a MAC address: when a port leaves one of
> them, its driver removes the port from the entry the other group still
> needs. Jens Emil Schulz Østergaard showed in a review of the lan9645x
> driver [1] that the driver cannot count its way out of it, as the bridge
> also notifies switchdev of changes to an existing port group.
> 
> v2 made the bridge notify only when a group is joined or left, and counted
> the entries in DSA. Nikolay Aleksandrov showed on dsa_loop that a count
> per MAC address and VID cannot be exact: it cannot tell the failed
> addition of one group from the successful one of another, and neither can
> the check that keeps the replay from repeating a queued addition. He
> suggested to give each membership a cookie, which is what v3 does.
> 
> Patch 1 gives each port group and each host join a u64 cookie and passes
> it in the MDB object. Patch 2 stops the notifications for changes that
> the MDB object does not carry. A replace still notifies, with the same
> cookie, so that it retries an offload that had failed. Patch 3 indexes
> the MDB entries of DSA ports in an rhashtable. Patch 4 makes DSA count the
> entries on all ports, and hold one reference per cookie: a repeated
> addition does not take another one, and the deletion of a membership that
> the port has not accepted does not drop the one of another group. What is
> left of them when a port leaves a bridge, or fails to join it, is deleted
> before the drivers are told that it leaves.
> 
> Drivers other than DSA see one new field, which they can ignore, and fewer
> repeated additions.
> 
> The fix for the replay of the deletions, which stops at the first one that
> fails, is sent separately to net: "net: bridge: switchdev: continue MDB
> deletion replay on error". The series does not depend on it, but both
> change the lines around the calls in br_switchdev_mdb_replay(), so merging
> net into net-next will conflict there.
> 
> One case stays as it was. When the last port leaves an L2 group that the
> host has joined as well, br_multicast_sg_del_exclude_ports(), which is
> meant for (S, G) entries, clears host_joined without a notification. The
> host entry then stays in switchdev. With patch 4, DSA deletes it when the
> port leaves the bridge.
> 
> Tested in an arm64 virtme-ng VM on net-next (all four patches build
> cleanly with W=1 individually):
> 
> - bridge_mdb.sh, bridge_mdb_host.sh, bridge_mdb_port_down.sh,
>   bridge_igmp.sh (17/17) and bridge_mld.sh (15/15) all pass.
>   bridge_mdb_max.sh passes 67/73; the 6 failures are in
>   test_maxgroups_too_low() on ctl4/ctl6, where the test script itself
>   calls bridge_maxgroups_errmsg_check_cfg instead of ..._${CFG} on a
>   control-plane add that has no netlink extack.
> - On veth with ftrace on switchdev_port_obj_{add,del}: a port group
>   added, replaced twice (including source_list) and deleted makes 4
>   additions and 2 deletions; a host join added, replaced and deleted
>   makes 2 and 1; IGMPv3 EXCLUDE {}, BLOCK {S1}, ALLOW {S2} followed by
>   delete makes 3 additions and 3 deletions (down from 6 and 3).
> - On dsa_loop with test-only MDB ops (supporting -ENOSPC injection on
>   port_mdb_add) and a test-only knob to skip the deletion replay, traced
>   with dsa_mdb_* events:
>   - two groups sharing one MAC (239.1.1.1, 239.129.1.1) produce add_hw,
>     add_bump (refcount 2), del_drop (1), del_hw;
>   - failed add of G1 (-ENOSPC), successful add of G2 on the same MAC,
>     then del of G1 leaves G2 untouched (no driver call); del of G2 calls
>     del_hw;
>   - failed add of G1 (-ENOSPC), then replace retries and succeeds
>     (add_hw); a second replace on the offloaded G1 is a no-op (same
>     cookie); del calls del_hw;
>   - host join on br0 takes references on the CPU port, host replace is a
>     no-op, host del drops them cleanly;
>   - port leave with and without the deletion replay removes both
>     references, and re-joining and re-adding hits add_hw, with no kernel
>     warnings.
> 
> The code, the changelogs and this letter were drafted with Claude
> (Anthropic).
> 
> [1] https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/
> 
> Changes in v3:
> - Identify memberships by a u64 cookie in struct switchdev_obj_port_mdb
>   instead of counting per MAC address and VID (Nikolay Aleksandrov).
> - Compare the cookie in the replay's check for queued additions and on
>   the completion of an offload.
> - Notify switchdev of a replace again, with the same cookie, so that it
>   still retries a failed offload, as mlxsw needs. The changes of the
>   offload flags in v2's patch 1 are gone with that.
> - Do not pass the host joins that (S, G) entries inherit from (*, G) to
>   switchdev, neither in the replay nor in a deletion through netlink.
> - Drop v2's patch 2. The replay stays off while snooping is disabled, as
>   lan966x and mlxsw need. Its other part, going on past a failed
>   deletion, is the separate fix for net.
> - Look up the MDB entries of DSA ports in an rhashtable instead of a list.
> - Undo an addition on the other switches of the tree and on the conduit if
>   one of them refuses it, and let a deletion reach all switches even if
>   one fails it.
> - Delete the leftovers of a port before DSA_NOTIFIER_BRIDGE_LEAVE, also
>   when joining the bridge fails, and delete them from the DSA links of
>   other switches, the CPU port and the conduit too.
> - Update all comments on the address tracepoints, and dsa.rst.
> - Link to v2: https://lore.kernel.org/netdev/20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech/
> 
> ---
> Anatoliy Oleinikov (4):
>       net: switchdev, bridge: add membership cookie to MDB objects
>       net: bridge: mdb: notify switchdev only on membership changes
>       net: dsa: index port MDB entries in an rhashtable
>       net: dsa: track bridge MDB memberships by cookie on all ports
> 
>  Documentation/networking/dsa/dsa.rst |  16 ++-
>  include/net/dsa.h                    |  15 +-
>  include/net/switchdev.h              |   6 +
>  net/bridge/br_mdb.c                  |  12 +-
>  net/bridge/br_multicast.c            |  29 +++-
>  net/bridge/br_private.h              |   7 +-
>  net/bridge/br_switchdev.c            |  30 ++--
>  net/dsa/dsa.c                        |  20 +++
>  net/dsa/port.c                       | 259 +++++++++++++++++++++++++++--------
>  net/dsa/port.h                       |   9 +-
>  net/dsa/switch.c                     | 167 ++++++++++++++++++----
>  net/dsa/switch.h                     |   8 ++
>  net/dsa/trace.h                      |  24 ++--
>  net/dsa/user.c                       |   2 +-
>  net/switchdev/switchdev.c            |   1 +
>  15 files changed, 477 insertions(+), 128 deletions(-)
> ---
> base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
> change-id: 20261208-mdb-pair-65233035bfbc
> 
> Best regards,
> --  
> Anatoliy Oleinikov <admin@wizle.tech>

Hi Anatoliy,

I think cookies are the right way to count memberships. Hw install
needs separate tracking though. If two groups share a MAC/VID and VLAN recreation
clears the hw entry, replacing either group should reinstall it and leave the
count at two. In v3 the existing cookie makes replace a noop.

Failed deletion or rollback also needs to leave enough state for
cleanup to be retried. The silent L2 host leave needs to retire its
cookie so repeated joins don't accumulate refs.

I'd keep the current IGMPv3/MLDv2 notifications so state changes can
still retry a failed add.

Also since patch 3 is a performance change, please include before/after numbers
for the same cookie implementation with and without the hash table. How long is
RTNL held during MDB replay and teardown at small and large group counts?

Cheers,
  Nik
