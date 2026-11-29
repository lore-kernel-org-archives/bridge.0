Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963506;
	b=In4SdZBB7GDtUigl2j7vFruIW7xNs4Hqs4AiVsnKYnjK5jt970OqWL6S10gSQ1zGCEyH
	 +WH1jxN7370oynejsYzcy4JYRXXqC/s6c+6f9LWitnYucqZCjTXx0r65wRvxyD2hxmEB7
	 UUVCriUo735d9v8mj37ukndYSispeJcfeBFxEcLJKEPseLDhpb5k7FWNXZk2tmWaflJQr
	 3mvqcp+l/qJu72BXjEKQYG1HK78p6LjXrREEyNHvchzHh9OPJm4iWUqlSI7ARX34Nknoz
	 udaGYpJTO3ZkPdL1AdRnJ0Bn4Xgail9K4ov/nvgWwG0/U4FbEDcwnKgdR4tMYHm/1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rVFfKGuj9PLClh9oBeB129nNMQfRVWM4uZzfr7Zlp6U=;
	b=GNBvok0dQ8Ic1Z+BCtQTmeA0m0ZRZVzdcbBzV75QUWggGYoZNg84kQKU/3Xu+VLYTcp3
	 Z3pzQTbxysVtmWdueXD+14vY0Ow6geneVCgL6rz2vtUe3qqe7x/LLEbEZ7fbiMVebOkIL
	 Qps4Lsz6FEIcq9bUMwN43+x8y9SBppkj0PYY8+cj7MOLJvQY/EQs8xZ/1dQnh4GZFeFj2
	 9j689vMU+FSgn3IMZ6Xkb4RDtlBzhO9P4IY1RtpU/ZD8W+KjStmDS1IAf00dclZILoanc
	 NUA4WRXgFYDBbHs9haZupNW9REcvqvMcY90hSCn+XIuFLXbjfRxL8pEKw9x77Wr7Dwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W99Irw5j;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505A6606A31C
	for <bridge@lists.linux.dev>; Sun, 29 Nov 2026 14:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 505A6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W99Irw5j
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92109408212so192650996d6.1
        for <bridge@lists.linux.dev>; Sun, 29 Nov 2026 06:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795963504; x=1796568304; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVFfKGuj9PLClh9oBeB129nNMQfRVWM4uZzfr7Zlp6U=;
        b=W99Irw5j50P1f1Ib7jaLMzLqAlxil+8ldNb7tpE82BbB1e3bEFPfzrDAfP8SXxYOSN
         SewJAD6FvPcWSbctEQYdeC6k0XCxYTiF3p8XR0WzvQhR4EtmL5fyougdGnSDfCPJ01Aa
         xaJ/TpwxscfnzDazn/DLN2Aq6OmEaqjpRcEzVXV9vYGlCEGPKrca6Nz4GBoOTNXWWFK1
         XpH3Mv2AqHTKsxTo4t37OOptZqrk8HD/ltv1yuZtl8Ao5Uh4o5ZCYGkP4EDotpLm5fx6
         uPOF7ixbZSE/lBQZDayH65/YyVM53bNl3amCTu+i7R1pdloj6OHhDsJW4tjmUHwiBVI0
         Gj9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963504; x=1796568304;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVFfKGuj9PLClh9oBeB129nNMQfRVWM4uZzfr7Zlp6U=;
        b=FskjlviWFBC5aIsG1GDHd3UvcUR6GeHmOUvh0ZQy6L1nC7WdQhXxJa3fvpC2M9rwe7
         hM8cbYs0B0WizwRdlvYN+B85xIZmF7nXqkHRWcvu6D77vO3+7Qu31Sd9vZQKuDfbf6Le
         yv9LMWVIlQ4Hdl0SZLe8exvjhklk3Hopa7cYXFwD+3ULM7wsspFLO2Ma83OsnAdExCq/
         MrLqjUtmDupggJ8/FWeozQdwka7JpwH8VP4mkjDmcy1FTUZVZspo034mORWIib+Kr3fh
         DEqa/LGVU3fpHi7EEMqZZ6nbdxEAjNSuWlqyVuV34Zk09vxi3ogRj/OdXsGdUsbws+Go
         7WJg==
X-Forwarded-Encrypted: i=1; AL+hErHt1IwrMu1RrX6huHBSnIqKU7MjZjWAa6ucBV3jB5w+SqjBYGG6bm5dbyoNpH13XeMWzbgQXVM=@lists.linux.dev
X-Gm-Message-State: APuU4Z99rtwAX670HYcNL1n/s1pAjFGHFaanpcOAfRPTpRmlr98y3cpU
	D0932UROHur4L6H62KQkAmUEJa9Ql3doD3iNMtH0dLRrt7oRJ75SzgRgYwT4s+lJ1tJ6VpQ2VN4
	0Ususw7LbkQ==
X-Received: from qvqb1.prod.google.com ([2002:a0c:fb41:0:b0:921:8a:b56])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4014:b0:91e:9cb2:d528
 with SMTP id 6a1803df08f44-92134b88e30mr567417046d6.47.1795963503985; Sun, 29
 Nov 2026 06:45:03 -0800 (PST)
Date: Sun, 29 Nov 2026 09:45:03 -0500
In-Reply-To: <cover.1795447450.git.petrm@nvidia.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <cover.1795447450.git.petrm@nvidia.com>
Message-ID: <willemb.101cfd55e74b8@google.com>
Subject: Re: [PATCH net-next 00/13] net: Report requester's port ID in FDB notifications
From: willemb@google.com
To: Petr Machata <petrm@nvidia.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov <razor@blackwall.org>, bridge@lists.linux.dev, 
	Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin <aroulin@nvidia.com>, 
	mlxsw@nvidia.com
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Petr Machata wrote:
> Every netlink message carries a port ID in the nlmsg_pid header field. The
> port ID identifies a netlink socket. In a request it is the port ID of the
> socket that sent it. When a change that results from a request is
> announced to the multicast listeners, the kernel puts the port ID of the
> requester in nlmsg_pid of the notification. For changes that the kernel
> initiates by itself, such as aging, nlmsg_pid is zero.

> This is used by applications that both configure the kernel and listen to
> notifications from it. By comparing nlmsg_pid to the port ID of their own
> socket, they can tell their own changes apart from those made by someone
> else, and ignore the former. Commit 7b8f7a402d4c ("neighbour: fix  
> nlmsg_pid
> in notifications") fixed this for IP neighbours, citing quagga as one such
> application. Routes and nexthops report the port ID as well.

> For FDB entries, the notifications (RTM_NEWNEIGH and RTM_DELNEIGH with the
> AF_BRIDGE family) always carry zero, whoever caused them, so applications
> that manage FDB cannot do this sort of filtering. Hence this patchset.

> The patchset goes through the following steps:

> - FDB notifications are generated in two places. The bridge and VXLAN
>    drivers send their own from ndo_fdb_add, _del and _del_bulk, but these
>    NDOs are not given the port ID of the requester. For other drivers that
>    implement ndo_fdb_add / _del, the rtnetlink core sends a default
>    notification on their behalf. It has the port ID at hand, but does not
>    pass it on.

>    The obvious way to get the port ID to the bridge and VXLAN is to add it
>    to the NDO prototypes. But ndo_fdb_add and _del already carry many
>    arguments, and one more would further complicate the already unwieldy
>    prototypes, as well as require adjustments in every driver. Instead, in
>    patch #1, convert the prototypes of ndo_fdb_add, _del and _get to take a
>    new struct ndo_fdb_parms. ndo_fdb_get already has the port ID, but it
>    shares most of its arguments with the other two, so it makes sense to
>    treat them alike.

>    A dedicated structure has the advantage that both callers and callees
>    can refer to individual arguments by name instead of by position. Any
>    future additions boil down to a new field in the structure.

>    In patch #2, have ndo_dflt_fdb_add and ndo_dflt_fdb_del take the
>    structure as well. That simplifies the drivers that use the helper,  
> which
>    can now just pass the structure pointer right through.

>    In patch #3, move the port ID of ndo_fdb_get from an argument into the
>    structure and adjust drivers.

> - Now that the structure argument is available to the bridge driver, make
>    use of the fact in patch #4. Instead of unpacking the structure fields
>    and passing them on one by one, propagate the structure itself further
>    into the driver.

>    Then in patch #5, propagate the port ID all the way to where bridge
>    notifications are generated.

>    It is tempting to somehow use the parms structure more extensively in
>    VXLAN as well, but VXLAN has its own large set of protocol-specific
>    parameters. Passing the structure as such is not going to help that  
> much.
>    It looks like VXLAN would ideally need its own VXLAN-specific parms
>    structure. But since the complexity damage here is limited to VXLAN,
>    leave the status quo and in patch #6, just add the new parameter. The
>    patchset is large enough as it is.

> - Patch #7 is where the port ID in struct ndo_fdb_parms is initialized  
> from
>    the request. With that, notifications that the bridge and VXLAN send as  
> a
>    result of adding, replacing and deleting an entry carry the port ID.
>    Notifications that are not a result of a request still carry zero.

>    Patch #8 then adds the port ID argument to ndo_fdb_del_bulk, which does
>    not use the newly-introduced parms structure, and has the bridge and
>    VXLAN drivers use the now-available port ID for notifications.

>    Finally, patch #9 converts the rtnetlink fallback helper, so that the
>    notifications it sends on behalf of drivers that do not emit their own
>    carry the port ID as well.

> - Patches #10 to #13 add a selftest. Patches #10 to #12 extend the  
> rt-neigh
>    spec with attributes needed to build FDB delete requests, add the
>    NLM_F_BULK flag to the YNL Python library and add an RtnlNeighFamily
>    wrapper to the selftest library. Patch #13 then adds the test itself.  
> The
>    test is written in Python with YNL, because the usual shell tools cannot
>    show nlmsg_pid.

> Petr Machata (13):
>    net: Introduce struct ndo_fdb_parms
>    net: Pass struct ndo_fdb_parms to ndo_dflt_fdb_{add, del}()
>    net: Pass portid to ndo_fdb_get through the structure
>    net: bridge: Pass struct ndo_fdb_parms a bit further
>    net: bridge: Pass portid through FDB notifications
>    net: vxlan: Pass portid through FDB notifications
>    net: rtnetlink: Report port ID in bridge and VXLAN FDB notifications
>    net: rtnetlink: Report port ID in bulk FDB delete notifications
>    net: rtnetlink: Report port ID in fallback FDB notifications
>    netlink: specs: rt-neigh: Extend the delneigh request attributes
>    tools: ynl: Add NLM_F_BULK
>    selftests: net: lib: py: Add RtnlNeighFamily
>    selftests: net: Add a test for port ID in FDB notifications

>   Documentation/netlink/specs/rt-neigh.yaml     |   4 +
>   drivers/net/ethernet/intel/i40e/i40e_main.c   |  29 +-
>   drivers/net/ethernet/intel/ice/ice_main.c     |  43 ++-
>   drivers/net/ethernet/intel/igb/igb_main.c     |  14 +-
>   drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  14 +-
>   drivers/net/ethernet/mscc/ocelot_net.c        |  19 +-
>   .../net/ethernet/qlogic/qlcnic/qlcnic_main.c  |  38 ++-
>   drivers/net/macvlan.c                         |  33 +-
>   drivers/net/vxlan/vxlan_core.c                | 118 +++----
>   drivers/net/vxlan/vxlan_private.h             |   5 +-
>   drivers/net/vxlan/vxlan_vnifilter.c           |   6 +-
>   include/linux/netdevice.h                     |  43 ++-
>   include/linux/rtnetlink.h                     |   9 +-
>   net/bridge/br.c                               |   2 +-
>   net/bridge/br_fdb.c                           | 177 ++++++-----
>   net/bridge/br_netlink.c                       |   4 +-
>   net/bridge/br_private.h                       |  20 +-
>   net/bridge/br_sysfs_br.c                      |   2 +-
>   net/core/rtnetlink.c                          |  98 +++---
>   tools/net/ynl/pyynl/lib/ynl.py                |   2 +
>   tools/testing/selftests/net/Makefile          |   1 +
>   tools/testing/selftests/net/config            |   1 +
>   .../selftests/net/fdb_notify_portid.py        | 297 ++++++++++++++++++
>   .../testing/selftests/net/lib/py/__init__.py  |   6 +-
>   tools/testing/selftests/net/lib/py/ynl.py     |  10 +-
>   25 files changed, 669 insertions(+), 326 deletions(-)
>   create mode 100755 tools/testing/selftests/net/fdb_notify_portid.py

> --
> 2.56.1


This series no longer applies cleanly to current net-next (conflict in  
net/bridge/br_fdb.c reported by NIPA contest). Please rebase and repost v2  
with Nikolay's Reviewed-by carried forward.

--

pw-bot: cr
