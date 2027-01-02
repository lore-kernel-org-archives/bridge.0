Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876281;
	b=xd0EqwxbG7oq5VKIEdieLo2GNIh2EYw7l5grEByZNIubWxtULyyaTn8XqXNQfmpi5/ct
	 kekPLsF27VMf5kxNGEFaX2kI+wUa0/4j5kozppPjla02dumK3z/MtqNoKRqzpqoReCoPZ
	 zC2qauEJB5UaCZ/TX7eK/Ud/VM75282lfJp/5utgpXjDakuL2ERw1gGK+HbnZ/TPBf7xB
	 hLAAIu1YvBOrL7on95pwf+ZvoHgc5KAyFwtGNI8a/Ru+eX9JegRNfIhuOl0cyk4M5ERmN
	 8OTiMMjN4VSebPlka1tJgAboB6nEQqGfhkFYHXH9A9+AQTmjI5D6WUwwcpYlF7vUGXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=03BZHh9tYRP2T7wvlgLFPeCHTd8eLTOfCjPapJD7c3A=;
	b=DjybCpaj7Gt+B0Xa3xmEOQ85o6ULDbLAuJqHvfj4hmBoRoNi1Vnq/SQo7+idtEWQATUT
	 a7F4lOw07IvDwdng/yBXSkv9VcQhfxSkHnk6gqX2MFbB/s/fw6SQiGyfci2eIN6BIajVw
	 gfIXjy4TxYORliH6rK58hDS6iNjtJieiUeDOB/dl4ZYVOKsznOVDnbmxFxXDhDCfxrzdb
	 k7iet3iIbtJ5PtrZxOw4mzWc5ixRPMQHUEuERF39mxHA2U1rRiTEYWAVFmu89WiBy/LjQ
	 z1Du0pxgsx4LG1Aj6ucWOjusfhBQ/3EFIt2Jyb4zRFqItWx01sQps6AerzNZaP0b2bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ju23g6Z2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A09606A684
	for <bridge@lists.linux.dev>; Sat,  2 Jan 2027 07:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A09606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ju23g6Z2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so78354265e9.1
        for <bridge@lists.linux.dev>; Fri, 01 Jan 2027 23:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798876279; x=1799481079; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=03BZHh9tYRP2T7wvlgLFPeCHTd8eLTOfCjPapJD7c3A=;
        b=Ju23g6Z2gYDoKZHGqRUDyXk9Hzqafl7GdnReQegdOKNFyJ0PS1Uj0GTzNXSdl0Ygyo
         G14EUcJISfxQNSkQuqQ4+YunOl9Hg2rrzwFTap5yaBOPJtzywjJYm5pyktnyrwPmAv4+
         ffKZmmqQMaF+wIH4HYgFQkgp28THV/N3pIiIQ9VoAvXRnpU03KGPt+XbEovcAXZpB028
         cOEk7DyG9oajrTnVVO2bn7lJsdM/yOsyGNQqRk1+0kkMY45eBncN5mCiONB4QNceePFj
         WV/039it4kh6GiltqRfyBwlraRtc0ZHA8IbJit17hyeKiI7lEMpc7fBYBVN0Gi3tmzXU
         D5HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798876279; x=1799481079;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03BZHh9tYRP2T7wvlgLFPeCHTd8eLTOfCjPapJD7c3A=;
        b=LBQ8TWbut3O1Et+jZpnhTfRbzqwW+Ovlqa625B3WurfQ8OJ/GzGA4WyjFuZK66OBJ8
         GRi4DD/9CXyr4xc7LG21lXWx8mGejUrVnD1fcLF7rZzjlVAR6tdvz/gtB1prhfd2Iz53
         eLeaF6V3ssU4Tr7HNQ1sRgcLdI3qsH4TckLb61SR6hSXceYp+7/4MJ9i0uPvV8txv9TJ
         AoG4kIeR5u+m2Gi3q9ZoXknkusTSEyI2LeL1dm6xTFP9TZ79OCRA1xMnwFXwxiuuN2fj
         8bP82CokJRSJFmrIb/z6lmYkRSJAEZt+JDA6nDJdgz14gIz+J3v3abghqAn8WDKxdWGw
         +H1g==
X-Forwarded-Encrypted: i=1; AL+hErF6yrSbyVjCklV76oig0A4y2gSKqxqnrqCuOXMlmUEvpt9f6m9ootloPiRT8HAAkMOitfegveQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFhWfXFl+ze7TKkA0xBaQANDqG+ZclZ0WeUZXISLatHpQKljtqR
	iSZyqdw2wBQeTHdUpk2nJopeCeyLy5xsFLqllXo39vUa2iH2PFHMZdMHUWhcJFW24sQ=
X-Gm-Gg: AZFdTZdymnAsbtKUdX1O4c1/2al+/r2ktO8Mxhhmz/ZTRs8Y8g1TFLXbNFjF6U0gie+
	k56deI3lUH3B/oGv0WcCL7Svgt7ImojlWvBCWC2ahGIEwBKisDbtcwPIynCWeyxzxttQVAf9qi+
	bM0DVb3PoRlAJPI8/lVugxmSQ2WRqUNlHvqj86y0a7EoZ9nGfVDwMR51frrJTLcBZh+17OR3M5N
	xfgaMqgkAl4kwunPs8PnNOYyP5BQ4TpxGfMTOciJinsH3uUorsBmWuzMyX5MJQBcVVSHwcwODUo
	vVDUqy+pdKbxyg3FMdAwDHZ4+7SzGKlLBsnNP6uJQhCXVHq2sS6R9jt05KIJNtpoLs86lHFyvGj
	l4HlmBqkb1b4PdcC7IqJiLbDAbTAbmaZ4Sh2tPtkHeaCZr0zEdNQiWLyyCfuLrrCqsHp0ivSGsE
	xMZg4nbOwExba9L6JxChmjDcEg1vtPCC/OfJrKOAIwe1o/A5GozQR9+iJLu9Kvqxq8FBD8hTMGS
	QTGyk/I2wnA5ZZWY+JkZ0Z7lEPV4gjrn03KfdcVQRrwADquoubR8lew+ixqd4TytGpYsGUhtne4
	WuVkBj3dw5ifKes0CbixXGmBmo7EbjfjfASml2rgqG47/ZKw/cDeLdB9T8vG1Sty+P4qf3lsESd
	9HGs=
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr531493645e9.4.1798876278995;
        Fri, 01 Jan 2027 23:51:18 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm730908265e9.0.2027.01.01.23.51.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 23:51:18 -0800 (PST)
Message-ID: <afd5274e-670c-491e-9a08-e60ac09b5ad9@blackwall.org>
Date: Sat, 2 Jan 2027 09:51:17 +0200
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
Subject: Re: [PATCH net-next v4 0/3] net: bridge, dsa: track MDB memberships
 by cookie
Content-Language: en-US, bg
To: admin@wizle.tech, Jiri Pirko <jiri@resnulli.us>,
 Ivan Vecera <ivecera@redhat.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Cc: netdev@vger.kernel.org, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org, Florian Fainelli <f.fainelli@gmail.com>,
 =?UTF-8?Q?Jens_Emil_Schulz_=C3=98stergaard?=
 <jensemil.schulzostergaard@microchip.com>
References: <20270101-mdb-pair-v4-0-d83b0911ad3f@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20270101-mdb-pair-v4-0-d83b0911ad3f@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 02/01/2027 00:08, Anatoliy Oleinikov via B4 Relay wrote:
> A switch whose multicast entries are keyed by MAC address and VID cannot
> tell apart IP groups that share a MAC address: when a port leaves one of
> them, its driver removes the port from the entry the other group still
> needs. Jens Emil Schulz Østergaard showed in a review of the lan9645x
> driver [1] that the driver cannot count its way out of it, as the bridge
> also notifies switchdev of changes to an existing port group.
> 
> Nikolay Aleksandrov suggested to give each membership a cookie. Patch 1
> gives each port group and each host join one, and passes it in the MDB
> object. Patch 2 makes DSA count the MDB entries on all ports and hold one
> reference per cookie, on lists. Patch 3 replaces the lookups in these
> lists with rhashtables and changes nothing else, so patches 2 and 3
> compare the same implementation without and with the hash tables.
> 
> Patch 2 keeps two questions apart:
> 
> - Who needs an entry: the references. A repeated addition does not take
>    another one, and the deletion of a membership that the port has not
>    accepted does not drop the one of another group.
> - What the hardware has: a repeated addition always calls the driver
>    again. So if two groups share an entry and the hardware loses it because
>    the VLAN is deleted and added back, a replace of either group installs
>    it again, and the count stays at two.
> 
> If a driver fails a deletion or the rollback of an addition, the port that
> failed keeps the entry without references. The next group with that
> address takes it over. Otherwise the deletion is retried when a port
> leaves the bridge, only on the ports where it had failed.
> 
> Drivers other than DSA see one new field, which they can ignore. DSA
> drivers can now get a repeated port_mdb_add() on CPU ports and DSA links
> as well, as they always have on user ports.
> 
> br_switchdev_mdb_replay() still stops at the first deletion that fails.
> DSA deletes the memberships that this leaves behind when the port leaves
> the bridge. A patch that makes the replay go on follows separately, as it
> is not specific to DSA.
> 
> Time in br_switchdev_mdb_replay() under rtnl_lock in an arm64 virtme-ng
> VM (TCG, dsa_loop with no-op port_mdb_add/del ops, median of 3 runs via
> function_graph) when a port joins a bridge with N host groups (replay)
> and when a port with N port groups leaves it (teardown), before (patch 2,
> list) and after patch 3 (rhashtable):
> 
>    groups   replay (list / rht)      teardown (list / rht)
>    ------   ----------------------   ----------------------
>        16      2.5 ms /   2.4 ms        1.3 ms /   2.4 ms
>       256     28.7 ms /  17.1 ms        8.2 ms /  14.7 ms
>      1024     63.7 ms /  64.4 ms       39.2 ms /  55.9 ms
>      4096    383.7 ms / 236.9 ms      311.7 ms / 200.7 ms
>      8192   2230.3 ms / 490.0 ms     1132.5 ms / 395.5 ms
> 
> Tested in an arm64 virtme-ng VM on net-next (all three patches build
> cleanly with W=1 individually):
> 
> - bridge_mdb.sh, bridge_mdb_host.sh (3/3), bridge_mdb_port_down.sh (1/1),
>    bridge_igmp.sh (17/17) and bridge_mld.sh (15/15) all pass.
>    bridge_mdb_max.sh passes 73/79; the 6 failures are in
>    test_maxgroups_too_low() on ctl4/ctl6, where the test script itself
>    calls bridge_maxgroups_errmsg_check_cfg instead of ..._${CFG} on a
>    control-plane add that has no netlink extack.
> - On veth with ftrace on switchdev_port_obj_{add,del}: IGMPv3 EXCLUDE {},
>    BLOCK {S1}, ALLOW {S2} followed by delete still notifies on state
>    changes (6 additions and 3 deletions), as before this series.
> - On dsa_loop with test-only MDB ops (supporting -ENOSPC injection on
>    port_mdb_add and -EIO injection on port_mdb_del) and a test-only knob
>    to skip the deletion replay, traced with dsa_mdb_* events:
>    - two groups sharing one MAC (239.1.1.1, 239.129.1.1) on VLAN 10
>      produce add_hw and add_bump (refcount 2); deleting and re-adding
>      VLAN 10 followed by a replace of G1 calls add_hw again without
>      bumping the refcount; deleting G1 then drops refcount 2->1 (del_drop)
>      and deleting G2 calls del_hw;
>    - failed port_mdb_del (-EIO) keeps the entry on the port without
>      references; when the port leaves the bridge, the deletion is retried
>      and succeeds (del_hw err 0) before DSA_NOTIFIER_BRIDGE_LEAVE;
>    - failed add of G1 (-ENOSPC), successful add of G2 on the same MAC,
>      then del of G1 leaves G2 untouched (no driver call); del of G2 calls
>      del_hw;
>    - host join + port join on an L2 group (01:00:5e:02:02:02, VLAN 10):
>      deleting the port triggers br_multicast_sg_del_exclude_ports(),
>      which now notifies of the host leave and retires its cookie; a second
>      join/leave cycle starts from a fresh add_hw with no leaked references;
>    - port leave with the deletion replay skipped flushes both references
>      cleanly (del_drop + del_hw), with no kernel warnings in dmesg.
> 
> The code, the changelogs and this letter were drafted with Claude
> (Anthropic).
> 
> [1] https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/
> 
> Changes in v4 (after the review by Nikolay Aleksandrov):
> - Track what the hardware has separately from the memberships. A replace of
>    a known cookie calls the driver again instead of being a no-op, and does
>    not change the count. A new group with the same address calls it too if
>    the last call failed or the VLAN has been deleted since.
> - Keep an entry whose deletion or rollback failed, without references, on
>    the port that failed, so that the deletion can be retried. v3 forgot it.
> - Retire the cookie when the host leaves an L2 group because a port left
>    it: br_multicast_sg_del_exclude_ports() now notifies of that leave, so
>    repeated joins do not add up references.
> - Drop v3's patch 2 and keep the notifications for IGMPv3 and MLDv2 state
>    changes, so that these can still retry an addition that had failed.
> - Move all hash tables to the last patch, and measure the replay and the
>    teardown with and without them.
> - Link to v3: https://lore.kernel.org/netdev/20261227-mdb-pair-v3-0-689979a9b9e6@wizle.tech/
> 
> Changes in v3:
> - Identify memberships by a u64 cookie in struct switchdev_obj_port_mdb
>    instead of counting per MAC address and VID (Nikolay Aleksandrov).
> - Compare the cookie in the replay's check for queued additions and on
>    the completion of an offload.
> - Notify switchdev of a replace again, with the same cookie, so that it
>    still retries a failed offload, as mlxsw needs. The changes of the
>    offload flags in v2's patch 1 are gone with that.
> - Do not pass the host joins that (S, G) entries inherit from (*, G) to
>    switchdev, neither in the replay nor in a deletion through netlink.
> - Drop v2's patch 2. The replay stays off while snooping is disabled, as
>    lan966x and mlxsw need.
> - Look up the MDB entries of DSA ports in an rhashtable instead of a list.
> - Undo an addition on the other switches of the tree and on the conduit if
>    one of them refuses it, and let a deletion reach all switches even if
>    one fails it.
> - Delete the leftovers of a port before DSA_NOTIFIER_BRIDGE_LEAVE, also
>    when joining the bridge fails, and delete them from the DSA links of
>    other switches, the CPU port and the conduit too.
> - Update all comments on the address tracepoints, and dsa.rst.
> - Link to v2: https://lore.kernel.org/netdev/20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech/
> 
> ---
> Anatoliy Oleinikov (3):
>        net: switchdev, bridge: add membership cookie to MDB objects
>        net: dsa: track bridge MDB memberships by cookie on all ports
>        net: dsa: index port MDB entries in an rhashtable
> 
>   Documentation/networking/dsa/dsa.rst |  18 ++-
>   include/net/dsa.h                    |  20 ++-
>   include/net/switchdev.h              |   6 +
>   net/bridge/br_mdb.c                  |   3 +-
>   net/bridge/br_multicast.c            |  30 +++-
>   net/bridge/br_private.h              |   3 +
>   net/bridge/br_switchdev.c            |  28 +++-
>   net/dsa/dsa.c                        |  25 +++
>   net/dsa/port.c                       | 289 +++++++++++++++++++++++++++--------
>   net/dsa/port.h                       |   9 +-
>   net/dsa/switch.c                     | 254 ++++++++++++++++++++++++++----
>   net/dsa/switch.h                     |  11 ++
>   net/dsa/trace.h                      |  27 ++--
>   net/dsa/user.c                       |   2 +-
>   net/switchdev/switchdev.c            |   1 +
>   15 files changed, 605 insertions(+), 121 deletions(-)
> ---
> base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
> change-id: 20261208-mdb-pair-65233035bfbc
> 
> Best regards,
> --
> Anatoliy Oleinikov <admin@wizle.tech>
> 
> 

Thanks, there are a few nits (I'll reply in the patches), but otherwise the set looks good.
I think net-next is closed now though (https://netdev.bots.linux.dev/net-next.html)
you should re-send once it opens.

Cheers,
  Nik

--
pw-bot: defer

