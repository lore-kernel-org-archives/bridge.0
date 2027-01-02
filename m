Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878004;
	b=xiibqQnvlVT6ERn6msqgbNIKuL6y2obomY4HdATdZplqJ40jJ0n4e8BdVZMKOoSjmpPX
	 YrqArXtkDmLJOUASrct6+nUE9WY8duMshhfxh3VrMlu5Y+lF4r+oBvKilgQd6zMYsrzEe
	 MyoMkl8Fe0LfUsOupTFaZAz3LV7d7JCjMx62Wqj62z+E/nAKgfA2AB17nO1fchARf0Ptx
	 RrMDMRguZvU1LpvQ07ZqkO3KDSVCplF0w3qq0pBIVlKJvf/HGhJ3A7Ag34zRjX5Tr9Gz0
	 nBcw9U7FQXxhoeTbmPf8ucNRUl0LB+H+6YC4kp+xEtwOpNPlhL/KZ5gN4o+bRx60eUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lYVeN3yR185obXU/BMd8bSxJ9Nuo7M03RQgr1RzxIZg=;
	b=bjWUnEhM0/llgPrlaXbKlkNmywsJwQNpJG1z3xRZ6FCwDox8zYjjWsulSf6jtK8XBB7l
	 yPFEHIKcWFVCrBeso3IOtNZiCjo+Dw7lqh19VJ6qYFPFhl0Fw/5ryy9+agCs1L9LIDTyi
	 hCmOOjlUJlodBlBFD6F/lKe7XfWwAhC0EPFbdLB7/R6kNZ1t1ZSxYWzCeypOpFdyC1/z5
	 SODBlYSeRaffk/nyTSqj82cGoNJCVCHk6kKcW+Kelj9Az/JA2a/h2eG3rZ5vXuDdf/CrU
	 abUO4MUttWweHaYHhrubqrD4QJeWUzv9vqEkeFvNijzuUP2734c8lKwBptSiMcVCb0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=nwZC9t1i;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DEB606A683
	for <bridge@lists.linux.dev>; Sat,  2 Jan 2027 08:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DEB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=nwZC9t1i
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f2c0fc62b7so167766f8f.3
        for <bridge@lists.linux.dev>; Sat, 02 Jan 2027 00:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798878002; x=1799482802; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lYVeN3yR185obXU/BMd8bSxJ9Nuo7M03RQgr1RzxIZg=;
        b=nwZC9t1ielRXrAmdEIeKagjpp5pT9Jzsu3i8W6uSNcRNr3Zyi9RNDseRILMhfBFyAm
         eW8+UB6XZBEVeEIfd7WkwQVvuN/UkyUn51943iOu2hZIlvUMJq129Q0bcGWz4WDSLvCQ
         Aoi2zyr9FCzCnLbUbHC/SGutjGHmyDryCRSuBSovm6GM4VfMjyHeh00QTuYFciGGfZNS
         8VMo6vfhbrZjPm6jm5h1IY4k2EPRpOrkRgbM46xkh8zO5pTnTbyOZOeOBF1Rvy2dzKU9
         UtEl3bWSFrQ81Y0sKv8fHt7han/e32bMsBATHEzpVDJnKQTzcL4vwHcVCpwBNCQRiBiP
         OJfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878002; x=1799482802;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lYVeN3yR185obXU/BMd8bSxJ9Nuo7M03RQgr1RzxIZg=;
        b=BpSdKPWpfWVn1Wdb0su7QPdJpR+g439RLTUiDGSJsz/jVPHL9SSu6qCkwTH8gXH8bs
         oAJJK+NQ0prKLezrkKTlxjltQYK7dmSV0kluoVqedmiZP+pMiUqS6FCmubMUmnFW5BYm
         HZTVqv+3K9NFGPkwSaQcXrUEe03Y0qWCxKzpf4kleExrILZHgDj3UQbZ0/ytpkrQf3jc
         K76K9uqQM4hkn1GYtyHp0+iA6XgwHE92Pw8Xo5VW9VjNEIKlZPGW4JAErEd1t9dNmtWJ
         N5xi3GsQpwzb/FHaO1t9xgPMsjg/llyKBX+gyNbdsAiHT/TFDYMF+byIF+PavU4KoarP
         3CvA==
X-Forwarded-Encrypted: i=1; AL+hErHKRGgSxIhK0xWAJ5R66x3+hOcQ+0fEzQXhnINN+wepEjOD44yUV3/aSMF3E95AVkDPd/KIsZc=@lists.linux.dev
X-Gm-Message-State: AB4q+uE6nThEbtaEL9LEGtVYYPg0ucu5SYJfgnNPGJec1AgEO5botbi/
	z7qWDV5zV4w8mO5Q/eigpRXf99HdyaCmBDv9ywL3AkTo3FRTcoXltx7XY0ui9RdOfo4=
X-Gm-Gg: AZFdTZf2fQXhpMIw7XwCWvdoyv9cVVFkvwFLd+Rkrx0cYe6ppkwi2Rtus8A0w3SEvF5
	OISIlcNBkY4ghpSxbSscvo/MLkiWjYzD+ujlstnKfvbwPhPBdNbHNs81sW8tcFXDLJUFX1yywfI
	NE908TnhePlG+qMhOFydLbSGgmvafIqUkKgcQXWtp4iK5BT3HFERvxxKzbxzmQfRRKBtuBUpYYi
	XlmkmYABv1zysceYOmeAZP+6TYSfT48V/MIw7oOHAI48AdrG8JVJjrCfV1aAJH7VQqDEQZgSFPg
	Bm5O1w2TsO7JP0furH59kowizGqATL7NeLxAglDSNpaBlMJeQuj+6tmtgD9ckpdUIVPOmYfVJyn
	O6R//REfvJjIcJPZPSu3aop9RZwkrHVnPwgnJCZsEDa4va7mY7WzBIAZPG+t1KRae/gGW3md6bP
	AhLgCg3s0FRtLmzM49TTNX4Xk5MZe2YsQnu6ss2qctLk+seQPIVn21kOGpAJKiCINhbq55+Xfll
	BJPMHEO4I2iWaguy+lJFvzaeRBPQj6KD8TEovQj0bdZt/wUckOHVoIvuvAU6wdn/n+DH+GfqpDO
	ff+41wlToFrOu4ubXvl7YGf4tXf5n/+v130nrwxmz2fR8khVtoIiwrCKXopTysvFWO3bu1vWVQP
	AlJudKnGG3qh7dgTfTBjy8+gv
X-Received: by 2002:a05:6000:24c4:b0:4eb:79c2:7d8c with SMTP id ffacd0b85a97d-4f00dc011e3mr52051517f8f.22.1798878001482;
        Sat, 02 Jan 2027 00:20:01 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f188bc7d3asm8561518f8f.20.2027.01.02.00.19.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 00:20:00 -0800 (PST)
Message-ID: <34b5c3f7-03ad-426f-8f73-0b10bab4541a@blackwall.org>
Date: Sat, 2 Jan 2027 10:19:59 +0200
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
Subject: Re: [PATCH net-next v4 2/3] net: dsa: track bridge MDB memberships by
 cookie on all ports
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
 <20270101-mdb-pair-v4-2-d83b0911ad3f@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20270101-mdb-pair-v4-2-d83b0911ad3f@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/01/2027 00:08, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> DSA passes the MDB additions and deletions of a user port straight to the
> driver. When two groups with one MAC address and VID are on a port and
> one of them leaves, the driver removes the port from the entry that the
> other still needs. On CPU ports and DSA links the entries are counted,
> but the count goes wrong when a deletion comes for an addition that had
> failed, or when an addition is repeated.
> 
> Count the entries on all ports, and use the cookie of the MDB object to
> decide what to count. Each user port keeps a list of the memberships it
> has accepted. A deletion with a cookie that is not there gets
> -EOPNOTSUPP, which switchdev does not report, and does not touch the
> entry of another group. So each membership holds exactly one reference on
> each port that its addition reached, and on the multicast address of the
> conduit if it is a host join.
> 
> What the hardware has is a separate question from who needs it. Deleting
> a VLAN from a port can take its MDB entries along, and the groups stay in
> the bridge when the VLAN is added back. So an addition with a known
> cookie, which the bridge sends when a group is replaced or its state
> changes, takes no reference but does call the driver again. User ports
> have always had such repeated calls; now CPU ports and DSA links get them
> too. If the call fails, the references stay, the bridge learns of the
> error, and the next addition tries again. Each entry also records whether
> the hardware is known to have it. That is not so after a failed call or
> the deletion of its VLAN, and then a new group with the same address calls
> the driver as well, rather than only take a reference.
> 
> An addition must reach all switches of the tree or none of them. Add
> dsa_tree_notify_robust(), which undoes the addition on the switches that
> took it before another one refused, and undo the address of the conduit
> as well. No switch needs to undo a part of its own, as a host address is
> on only one port of each. A deletion must reach all switches, so an error
> of one no longer keeps the others from seeing it.
> 
> A driver can fail a deletion, or the rollback of an addition. The group is

Felix/ocelot can leave mc->pgid dangling if allocating a replacement pgid
fails during delete. The new retry can deref that ptr. Add can also change the
driver's mcast state before LEARN fails. DSA discards the cookie on that error
so the subsequent delete never reaches the driver. Make the failed delete safe
to retry and make sure a failed add is unwound or leaves enough state for cleanup.

> gone from the bridge then, so its reference must not stay: it would keep
> the entry in place also after a later group with that address has left.
> Drop it, but keep the entry, without references, on the port that failed.
> This is all that a retry needs, and it leaves out the switches that have
> succeeded. The next group with that address takes the entry over, and its
> deletion deletes it. Otherwise the deletion is retried when a port leaves
> the bridge. What fails again is forgotten on that port, and on the CPU
> port and the DSA links once the last port of the bridge leaves, as the
> drivers do not know the bridge after that.
> 
> Some memberships can be left when a port leaves the bridge. The replay of
> the deletions misses an addition that is still in the deferred queue and
> is delivered after it, and nothing undoes a replay of additions that
> failed partway. Delete them through the same path, so that the references
> on the DSA links of other switches, on the CPU port and on the conduit go
> as well. Do it before DSA_NOTIFIER_BRIDGE_LEAVE, also when joining the
> bridge fails: after it, drivers such as ocelot no longer know the bridge
> of the port, which they need to find the entry.
> 
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>   Documentation/networking/dsa/dsa.rst |  18 ++-
>   include/net/dsa.h                    |  14 +-
>   net/dsa/dsa.c                        |   5 +
>   net/dsa/port.c                       | 269 +++++++++++++++++++++++++++--------
>   net/dsa/port.h                       |   8 +-
>   net/dsa/switch.c                     | 153 +++++++++++++++++---
>   net/dsa/switch.h                     |  10 ++
>   net/dsa/trace.h                      |  27 ++--
>   8 files changed, 402 insertions(+), 102 deletions(-)
> 
> diff --git a/Documentation/networking/dsa/dsa.rst b/Documentation/networking/dsa/dsa.rst
> index 7edfdd555f058..2128dca396d2f 100644
> --- a/Documentation/networking/dsa/dsa.rst
> +++ b/Documentation/networking/dsa/dsa.rst
> @@ -863,9 +863,9 @@ The drivers which act upon the ``dsa_db`` argument in ``port_fdb_add``,
>   
>   DSA associates each offloaded bridge and each offloaded LAG with a one-based ID
>   (``struct dsa_bridge :: num``, ``struct dsa_lag :: id``) for the purposes of
> -refcounting addresses on shared ports. Drivers may piggyback on DSA's numbering
> -scheme (the ID is readable through ``db->bridge.num`` and ``db->lag.id``) or may
> -implement their own.
> +refcounting addresses on shared ports, and multicast addresses on user ports
> +too. Drivers may piggyback on DSA's numbering scheme (the ID is readable through
> +``db->bridge.num`` and ``db->lag.id``) or may implement their own.
>   
>   Only the drivers which declare support for FDB isolation are notified of FDB
>   entries on the CPU port belonging to ``DSA_DB_PORT`` databases.
> @@ -1013,12 +1013,20 @@ Bridge VLAN filtering
>   - ``port_mdb_add``: bridge layer function invoked when the bridge wants to install
>     a multicast database entry. The switch hardware should be programmed with the
>     specified address in the specified VLAN ID in the forwarding database
> -  associated with this VLAN ID.
> +  associated with this VLAN ID. Multicast groups that share a MAC address and
> +  VLAN ID are reference counted on every port, and the method is not called for
> +  each of them. It is called again for an entry that is already there when the
> +  bridge notifies of a group again, for example when it is replaced, or when the
> +  hardware may have lost the entry. The driver must then program the entry again
> +  and return 0, not an error such as ``-EEXIST``.
>   
>   - ``port_mdb_del``: bridge layer function invoked when the bridge wants to remove a
>     multicast database entry, the switch hardware should be programmed to delete
>     the specified MAC address from the specified VLAN ID if it was mapped into
> -  this port forwarding database.
> +  this port forwarding database. It is called when the last of the groups that
> +  share the address leaves the port. If it fails, it is called again when a port
> +  leaves the bridge, before ``port_bridge_leave``, unless a group with that
> +  address has been added in the meantime.
>   
>   Link aggregation
>   ----------------
> diff --git a/include/net/dsa.h b/include/net/dsa.h
> index a81fe7ae4d182..9d9a398c05dd3 100644
> --- a/include/net/dsa.h
> +++ b/include/net/dsa.h
> @@ -322,12 +322,19 @@ struct dsa_port {
>   	const struct ethtool_ops *orig_ethtool_ops;
>   
>   	/* List of MAC addresses that must be forwarded on this port.
> -	 * These are only valid on CPU ports and DSA links.
> +	 * @fdbs is only valid on CPU ports and DSA links, @mdbs on all ports.
>   	 */
>   	struct mutex		addr_lists_lock;
>   	struct list_head	fdbs;
>   	struct list_head	mdbs;
>   
> +	/* The bridge MDB memberships that this port has accepted. Each holds
> +	 * one reference on @mdbs of this port or, for a host join, of the CPU
> +	 * port, and of the DSA links on the way. Valid only on user ports,
> +	 * under rtnl_lock.
> +	 */
> +	struct list_head	bridge_mdbs;
> +

Shorten this comment to say that bridge_mdbs is used only on user ports and protected
by RTNL. The commit message already explains how a cookie owns refs along the path.

>   	struct mutex		vlans_lock;
>   	union {
>   		/* List of VLANs that CPU and DSA ports are members of.
> @@ -377,7 +384,12 @@ struct dsa_db {
>   struct dsa_mac_addr {
>   	unsigned char addr[ETH_ALEN];
>   	u16 vid;
> +	/* On dsa_port::mdbs, 0 if only the deletion from hardware is left */
>   	refcount_t refcount;
> +	/* Used only on dsa_port::mdbs: the hardware is known to have the entry,
> +	 * so that another reference does not need a call to the driver
> +	 */
> +	bool installed;
>   	struct list_head list;
>   	struct dsa_db db;
>   };
> diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
> index 2771c34e84005..09d7104aa3b9d 100644
> --- a/net/dsa/dsa.c
> +++ b/net/dsa/dsa.c
> @@ -1104,6 +1104,7 @@ static struct dsa_port *dsa_port_touch(struct dsa_switch *ds, int index)
>   	mutex_init(&dp->vlans_lock);
>   	INIT_LIST_HEAD(&dp->fdbs);
>   	INIT_LIST_HEAD(&dp->mdbs);
> +	INIT_LIST_HEAD(&dp->bridge_mdbs);
>   	INIT_LIST_HEAD(&dp->vlans); /* also initializes &dp->user_vlans */
>   	INIT_LIST_HEAD(&dp->list);
>   	list_add_tail(&dp->list, &dst->ports);
> @@ -1776,6 +1777,10 @@ bool dsa_mdb_present_in_other_db(struct dsa_switch *ds, int port,
>   		if (!ether_addr_equal(a->addr, mdb->addr) || a->vid != mdb->vid)
>   			continue;
>   
> +		/* Nobody needs an entry that only waits for its deletion */
> +		if (!refcount_read(&a->refcount))
> +			continue;
> +
>   		if (a->db.type == db.type && !dsa_db_equal(&a->db, &db))
>   			return true;
>   	}
> diff --git a/net/dsa/port.c b/net/dsa/port.c
> index 54c9709840952..f07a049587866 100644
> --- a/net/dsa/port.c
> +++ b/net/dsa/port.c
> @@ -11,6 +11,7 @@
>   #include <linux/notifier.h>
>   #include <linux/of_mdio.h>
>   #include <linux/of_net.h>
> +#include <linux/rtnetlink.h>
>   
>   #include "dsa.h"
>   #include "port.h"
> @@ -35,6 +36,13 @@ static int dsa_port_notify(const struct dsa_port *dp, unsigned long e, void *v)
>   	return dsa_tree_notify(dp->ds->dst, e, v);
>   }
>   
> +/* Like dsa_port_notify(), but undoes @e_up with @e_down if a switch fails it */
> +static int dsa_port_notify_robust(const struct dsa_port *dp, unsigned long e_up,
> +				  unsigned long e_down, void *v)
> +{
> +	return dsa_tree_notify_robust(dp->ds->dst, e_up, e_down, v);
> +}
> +
>   static void dsa_port_notify_bridge_fdb_flush(const struct dsa_port *dp, u16 vid)
>   {
>   	struct net_device *brport_dev = dsa_port_to_bridge_port(dp);
> @@ -423,6 +431,188 @@ static void dsa_port_switchdev_unsync_attrs(struct dsa_port *dp,
>   	dp->ageing_time = 0;
>   }
>   
> +/* A bridge MDB membership that a user port has accepted. Memberships that share
> + * a MAC address and VID share an entry of the driver too, so only the cookie
> + * tells which of them holds a reference on it.
> + */
> +struct dsa_bridge_mdb {
> +	struct list_head list;
> +	u64 cookie;
> +	unsigned char addr[ETH_ALEN];
> +	u16 vid;
> +	bool host;
> +};
> +
> +static struct dsa_bridge_mdb *dsa_port_bridge_mdb_find(struct dsa_port *dp,
> +						       u64 cookie)
> +{
> +	struct dsa_bridge_mdb *entry;
> +
> +	list_for_each_entry(entry, &dp->bridge_mdbs, list)
> +		if (entry->cookie == cookie)
> +			return entry;
> +
> +	return NULL;
> +}
> +
> +static struct dsa_db dsa_port_bridge_mdb_db(const struct dsa_port *dp)
> +{
> +	struct dsa_db db = {
> +		.type = DSA_DB_BRIDGE,
> +		.bridge = *dp->bridge,
> +	};
> +
> +	if (!dp->ds->fdb_isolation)
> +		db.bridge.num = 0;
> +
> +	return db;
> +}
> +
> +static int dsa_port_bridge_mdb_add(struct dsa_port *dp,
> +				   const struct switchdev_obj_port_mdb *mdb,
> +				   bool host)
> +{
> +	unsigned long e_down = host ? DSA_NOTIFIER_HOST_MDB_DEL :
> +				      DSA_NOTIFIER_MDB_DEL;
> +	unsigned long e_up = host ? DSA_NOTIFIER_HOST_MDB_ADD :
> +				    DSA_NOTIFIER_MDB_ADD;
> +	struct net_device *conduit = dsa_port_to_conduit(dp);
> +	struct dsa_notifier_mdb_info info = {
> +		.dp = dp,
> +		.mdb = mdb,
> +		.db = dsa_port_bridge_mdb_db(dp),
> +	};
> +	struct dsa_bridge_mdb *entry;
> +	int err;
> +
> +	ASSERT_RTNL();
> +
> +	if (WARN_ON_ONCE(!mdb->cookie))
> +		return -EINVAL;
> +
> +	/* The bridge repeats the addition when the state of the group changes
> +	 * or when it is replaced. The membership holds its references already,
> +	 * but the hardware may have lost the entry, so program it again. If
> +	 * that fails, the membership stays, and the next addition retries it.
> +	 */
> +	if (dsa_port_bridge_mdb_find(dp, mdb->cookie)) {
> +		info.refresh = true;
> +		return dsa_port_notify(dp, e_up, &info);
> +	}
> +
> +	entry = kzalloc_obj(*entry);
> +	if (!entry)
> +		return -ENOMEM;
> +
> +	entry->cookie = mdb->cookie;
> +	ether_addr_copy(entry->addr, mdb->addr);
> +	entry->vid = mdb->vid;
> +	entry->host = host;
> +
> +	if (host) {
> +		err = dev_mc_add(conduit, mdb->addr);
> +		if (err)
> +			goto err_free;
> +	}
> +
> +	err = dsa_port_notify_robust(dp, e_up, e_down, &info);
> +	if (err)
> +		goto err_mc_del;
> +
> +	list_add_tail(&entry->list, &dp->bridge_mdbs);
> +
> +	return 0;
> +
> +err_mc_del:
> +	if (host)
> +		dev_mc_del(conduit, mdb->addr);
> +err_free:
> +	kfree(entry);
> +	return err;
> +}
> +
> +static int dsa_port_bridge_mdb_del(struct dsa_port *dp,
> +				   const struct switchdev_obj_port_mdb *mdb,
> +				   bool host)
> +{
> +	unsigned long e = host ? DSA_NOTIFIER_HOST_MDB_DEL :
> +				 DSA_NOTIFIER_MDB_DEL;
> +	struct dsa_notifier_mdb_info info = {
> +		.dp = dp,
> +		.mdb = mdb,
> +		.db = dsa_port_bridge_mdb_db(dp),
> +	};
> +	struct dsa_bridge_mdb *entry;
> +	int err, mc_err;
> +
> +	ASSERT_RTNL();
> +
> +	/* A membership whose addition failed, or that is deleted already, holds
> +	 * no reference. The bridge deletes it all the same, and must not take
> +	 * away the entry of another one.
> +	 */
> +	entry = dsa_port_bridge_mdb_find(dp, mdb->cookie);
> +	if (!entry)
> +		return -EOPNOTSUPP;
> +
> +	/* The membership ends here in any case. A port whose driver fails keeps
> +	 * the entry without references, see dsa_port_mdb_retry_del().
> +	 */
> +	list_del(&entry->list);
> +	kfree(entry);
> +
> +	err = dsa_port_notify(dp, e, &info);
> +	if (!err)
> +		err = info.err;
> +
> +	if (host) {
> +		mc_err = dev_mc_del(dsa_port_to_conduit(dp), mdb->addr);
> +		if (!err)
> +			err = mc_err;
> +	}
> +
> +	return err;
> +}
> +
> +/* Delete what is left of the bridge MDB on a port that leaves the bridge: the
> + * deletions that the bridge replays miss an addition that the switchdev
> + * deferred queue delivers after them, and nothing undoes a replay of additions
> + * that failed partway. Then retry the deletions that had failed. Must run while
> + * the drivers still have the port in the bridge, i.e. before
> + * DSA_NOTIFIER_BRIDGE_LEAVE.
> + */
> +static void dsa_port_bridge_mdb_flush(struct dsa_port *dp)
> +{
> +	struct dsa_db db = dsa_port_bridge_mdb_db(dp);
> +	struct dsa_bridge_mdb *entry, *tmp;
> +	struct dsa_port *other_dp;
> +	bool last;
> +
> +	list_for_each_entry_safe(entry, tmp, &dp->bridge_mdbs, list) {
> +		struct switchdev_obj_port_mdb mdb = {
> +			.obj.id = entry->host ? SWITCHDEV_OBJ_ID_HOST_MDB :
> +						SWITCHDEV_OBJ_ID_PORT_MDB,
> +			.vid = entry->vid,
> +			.cookie = entry->cookie,
> +		};
> +
> +		ether_addr_copy(mdb.addr, entry->addr);
> +
> +		/* Frees the entry. An error is retried below. */
> +		dsa_port_bridge_mdb_del(dp, &mdb, entry->host);
> +	}
> +
> +	/* The shared ports get another chance when the next port leaves */
> +	last = refcount_read(&dp->bridge->refcount) == 1;
> +
> +	list_for_each_entry(other_dp, &dp->ds->dst->ports, list) {
> +		if (other_dp == dp)
> +			dsa_port_mdb_retry_del(other_dp, db, true);
> +		else if (dsa_port_is_cpu(other_dp) || dsa_port_is_dsa(other_dp))
> +			dsa_port_mdb_retry_del(other_dp, db, last);
> +	}
> +}
> +
>   static int dsa_port_bridge_create(struct dsa_port *dp,
>   				  struct net_device *br,
>   				  struct netlink_ext_ack *extack)
> @@ -463,6 +653,7 @@ static void dsa_port_bridge_destroy(struct dsa_port *dp,
>   {
>   	struct dsa_bridge *bridge = dp->bridge;
>   
> +	WARN_ON(!list_empty(&dp->bridge_mdbs));
>   	dp->bridge = NULL;
>   
>   	if (!refcount_dec_and_test(&bridge->refcount))
> @@ -534,6 +725,7 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
>   					&dsa_user_switchdev_blocking_notifier);
>   	dsa_flush_workqueue();
>   out_rollback_unbridge:
> +	dsa_port_bridge_mdb_flush(dp);
>   	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
>   out_rollback:
>   	dsa_port_bridge_destroy(dp, br);
> @@ -570,6 +762,8 @@ void dsa_port_bridge_leave(struct dsa_port *dp, struct net_device *br)
>   
>   	info.bridge = *dp->bridge;
>   
> +	dsa_port_bridge_mdb_flush(dp);
> +
>   	/* Here the port is already unbridged. Reflect the current configuration
>   	 * so that drivers can program their chips accordingly.
>   	 */
> @@ -1169,40 +1363,16 @@ int dsa_port_fdb_dump(struct dsa_port *dp, dsa_fdb_dump_cb_t *cb, void *data)
>   	return ds->ops->port_fdb_dump(ds, port, cb, data);
>   }
>   
> -int dsa_port_mdb_add(const struct dsa_port *dp,
> +int dsa_port_mdb_add(struct dsa_port *dp,
>   		     const struct switchdev_obj_port_mdb *mdb)
>   {
> -	struct dsa_notifier_mdb_info info = {
> -		.dp = dp,
> -		.mdb = mdb,
> -		.db = {
> -			.type = DSA_DB_BRIDGE,
> -			.bridge = *dp->bridge,
> -		},
> -	};
> -
> -	if (!dp->ds->fdb_isolation)
> -		info.db.bridge.num = 0;
> -
> -	return dsa_port_notify(dp, DSA_NOTIFIER_MDB_ADD, &info);
> +	return dsa_port_bridge_mdb_add(dp, mdb, false);
>   }
>   
> -int dsa_port_mdb_del(const struct dsa_port *dp,
> +int dsa_port_mdb_del(struct dsa_port *dp,
>   		     const struct switchdev_obj_port_mdb *mdb)
>   {
> -	struct dsa_notifier_mdb_info info = {
> -		.dp = dp,
> -		.mdb = mdb,
> -		.db = {
> -			.type = DSA_DB_BRIDGE,
> -			.bridge = *dp->bridge,
> -		},
> -	};
> -
> -	if (!dp->ds->fdb_isolation)
> -		info.db.bridge.num = 0;
> -
> -	return dsa_port_notify(dp, DSA_NOTIFIER_MDB_DEL, &info);
> +	return dsa_port_bridge_mdb_del(dp, mdb, false);
>   }
>   
>   static int dsa_port_host_mdb_add(const struct dsa_port *dp,
> @@ -1229,24 +1399,10 @@ int dsa_port_standalone_host_mdb_add(const struct dsa_port *dp,
>   	return dsa_port_host_mdb_add(dp, mdb, db);
>   }
>   
> -int dsa_port_bridge_host_mdb_add(const struct dsa_port *dp,
> +int dsa_port_bridge_host_mdb_add(struct dsa_port *dp,
>   				 const struct switchdev_obj_port_mdb *mdb)
>   {
> -	struct net_device *conduit = dsa_port_to_conduit(dp);
> -	struct dsa_db db = {
> -		.type = DSA_DB_BRIDGE,
> -		.bridge = *dp->bridge,
> -	};
> -	int err;
> -
> -	if (!dp->ds->fdb_isolation)
> -		db.bridge.num = 0;
> -
> -	err = dev_mc_add(conduit, mdb->addr);
> -	if (err)
> -		return err;
> -
> -	return dsa_port_host_mdb_add(dp, mdb, db);
> +	return dsa_port_bridge_mdb_add(dp, mdb, true);
>   }
>   
>   static int dsa_port_host_mdb_del(const struct dsa_port *dp,
> @@ -1258,8 +1414,13 @@ static int dsa_port_host_mdb_del(const struct dsa_port *dp,
>   		.mdb = mdb,
>   		.db = db,
>   	};
> +	int err;
>   
> -	return dsa_port_notify(dp, DSA_NOTIFIER_HOST_MDB_DEL, &info);
> +	err = dsa_port_notify(dp, DSA_NOTIFIER_HOST_MDB_DEL, &info);
> +	if (err)
> +		return err;
> +
> +	return info.err;
>   }
>   
>   int dsa_port_standalone_host_mdb_del(const struct dsa_port *dp,
> @@ -1273,24 +1434,10 @@ int dsa_port_standalone_host_mdb_del(const struct dsa_port *dp,
>   	return dsa_port_host_mdb_del(dp, mdb, db);
>   }
>   
> -int dsa_port_bridge_host_mdb_del(const struct dsa_port *dp,
> +int dsa_port_bridge_host_mdb_del(struct dsa_port *dp,
>   				 const struct switchdev_obj_port_mdb *mdb)
>   {
> -	struct net_device *conduit = dsa_port_to_conduit(dp);
> -	struct dsa_db db = {
> -		.type = DSA_DB_BRIDGE,
> -		.bridge = *dp->bridge,
> -	};
> -	int err;
> -
> -	if (!dp->ds->fdb_isolation)
> -		db.bridge.num = 0;
> -
> -	err = dev_mc_del(conduit, mdb->addr);
> -	if (err)
> -		return err;
> -
> -	return dsa_port_host_mdb_del(dp, mdb, db);
> +	return dsa_port_bridge_mdb_del(dp, mdb, true);
>   }
>   
>   int dsa_port_vlan_add(struct dsa_port *dp,
> diff --git a/net/dsa/port.h b/net/dsa/port.h
> index 6bc3291573c02..f7584b4f62cc3 100644
> --- a/net/dsa/port.h
> +++ b/net/dsa/port.h
> @@ -63,17 +63,17 @@ int dsa_port_lag_fdb_add(struct dsa_port *dp, const unsigned char *addr,
>   int dsa_port_lag_fdb_del(struct dsa_port *dp, const unsigned char *addr,
>   			 u16 vid);
>   int dsa_port_fdb_dump(struct dsa_port *dp, dsa_fdb_dump_cb_t *cb, void *data);
> -int dsa_port_mdb_add(const struct dsa_port *dp,
> +int dsa_port_mdb_add(struct dsa_port *dp,
>   		     const struct switchdev_obj_port_mdb *mdb);
> -int dsa_port_mdb_del(const struct dsa_port *dp,
> +int dsa_port_mdb_del(struct dsa_port *dp,
>   		     const struct switchdev_obj_port_mdb *mdb);
>   int dsa_port_standalone_host_mdb_add(const struct dsa_port *dp,
>   				     const struct switchdev_obj_port_mdb *mdb);
>   int dsa_port_standalone_host_mdb_del(const struct dsa_port *dp,
>   				     const struct switchdev_obj_port_mdb *mdb);
> -int dsa_port_bridge_host_mdb_add(const struct dsa_port *dp,
> +int dsa_port_bridge_host_mdb_add(struct dsa_port *dp,
>   				 const struct switchdev_obj_port_mdb *mdb);
> -int dsa_port_bridge_host_mdb_del(const struct dsa_port *dp,
> +int dsa_port_bridge_host_mdb_del(struct dsa_port *dp,
>   				 const struct switchdev_obj_port_mdb *mdb);
>   int dsa_port_pre_bridge_flags(const struct dsa_port *dp,
>   			      struct switchdev_brport_flags flags,
> diff --git a/net/dsa/switch.c b/net/dsa/switch.c
> index e9bef66fea317..299bffcd94cc7 100644
> --- a/net/dsa/switch.c
> +++ b/net/dsa/switch.c
> @@ -164,27 +164,41 @@ static struct dsa_mac_addr *dsa_mac_addr_find(struct list_head *addr_list,
>   	return NULL;
>   }
>   
> +/* With @refresh, the caller holds a reference already and does not get another
> + * one, but the driver programs the entry again. An error leaves the references
> + * as they were.
> + */
>   static int dsa_port_do_mdb_add(struct dsa_port *dp,
>   			       const struct switchdev_obj_port_mdb *mdb,
> -			       struct dsa_db db)
> +			       struct dsa_db db, bool refresh)
>   {
>   	struct dsa_switch *ds = dp->ds;
>   	struct dsa_mac_addr *a;
>   	int port = dp->index;
>   	int err = 0;
>   
> -	/* No need to bother with refcounting for user ports */
> -	if (!(dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp))) {
> -		err = ds->ops->port_mdb_add(ds, port, mdb, db);
> -		trace_dsa_mdb_add_hw(dp, mdb->addr, mdb->vid, &db, err);
> -
> -		return err;
> -	}
> -
>   	mutex_lock(&dp->addr_lists_lock);
>   
>   	a = dsa_mac_addr_find(&dp->mdbs, mdb->addr, mdb->vid, db);
>   	if (a) {
> +		if (refresh || !a->installed) {
> +			err = ds->ops->port_mdb_add(ds, port, mdb, db);
> +			trace_dsa_mdb_add_hw(dp, mdb->addr, mdb->vid, &db, err);
> +			a->installed = !err;
> +		}

Before this patch dsa didn't call the driver again for an existing entry on a
shared port. Now every same cookie refresh calls it. Ocelot issues FORGET followed
by LEARN even if the port mask is unchanged, leaving a window without the programmed
multicast entry.

Skip the driver call on shared ports when the entry is already installed. A replace
should still reprogram a shared entry invalidated by VLAN deletion or a failed
hardware operation.

> +
> +		if (err || refresh)
> +			goto out;
> +
> +		if (!refcount_read(&a->refcount)) {
> +			/* Its deletion had failed. Now it is not due any more,
> +			 * and the bridge can be another one with the same ID.
> +			 */
> +			a->db = db;
> +			refcount_set(&a->refcount, 1);
> +			goto out;
> +		}
> +
>   		refcount_inc(&a->refcount);
>   		trace_dsa_mdb_add_bump(dp, mdb->addr, mdb->vid, &db,
>   				       &a->refcount);
> @@ -208,6 +222,7 @@ static int dsa_port_do_mdb_add(struct dsa_port *dp,
>   	a->vid = mdb->vid;
>   	a->db = db;
>   	refcount_set(&a->refcount, 1);
> +	a->installed = true;
>   	list_add_tail(&a->list, &dp->mdbs);
>   
>   out:
> @@ -216,6 +231,10 @@ static int dsa_port_do_mdb_add(struct dsa_port *dp,
>   	return err;
>   }
>   
> +/* Drops the reference of the caller even if the driver fails. The entry stays
> + * on the list without references then, for dsa_port_mdb_retry_del() or for the
> + * next addition of the address.
> + */
>   static int dsa_port_do_mdb_del(struct dsa_port *dp,
>   			       const struct switchdev_obj_port_mdb *mdb,
>   			       struct dsa_db db)
> @@ -225,14 +244,6 @@ static int dsa_port_do_mdb_del(struct dsa_port *dp,
>   	int port = dp->index;
>   	int err = 0;
>   
> -	/* No need to bother with refcounting for user ports */
> -	if (!(dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp))) {
> -		err = ds->ops->port_mdb_del(ds, port, mdb, db);
> -		trace_dsa_mdb_del_hw(dp, mdb->addr, mdb->vid, &db, err);
> -
> -		return err;
> -	}
> -
>   	mutex_lock(&dp->addr_lists_lock);
>   
>   	a = dsa_mac_addr_find(&dp->mdbs, mdb->addr, mdb->vid, db);
> @@ -242,7 +253,9 @@ static int dsa_port_do_mdb_del(struct dsa_port *dp,
>   		goto out;
>   	}
>   
> -	if (!refcount_dec_and_test(&a->refcount)) {
> +	/* Without references, an earlier deletion failed: just try it again */
> +	if (refcount_read(&a->refcount) &&
> +	    !refcount_dec_and_test(&a->refcount)) {
>   		trace_dsa_mdb_del_drop(dp, mdb->addr, mdb->vid, &db,
>   				       &a->refcount);
>   		goto out;
> @@ -251,7 +264,7 @@ static int dsa_port_do_mdb_del(struct dsa_port *dp,
>   	err = ds->ops->port_mdb_del(ds, port, mdb, db);
>   	trace_dsa_mdb_del_hw(dp, mdb->addr, mdb->vid, &db, err);
>   	if (err) {
> -		refcount_set(&a->refcount, 1);
> +		a->installed = false;
>   		goto out;
>   	}
>   
> @@ -264,6 +277,66 @@ static int dsa_port_do_mdb_del(struct dsa_port *dp,
>   	return err;
>   }
>   
> +/**
> + * dsa_port_mdb_retry_del - Retry the deletions of MDB entries that had failed.
> + * @dp: port to delete the entries from.
> + * @db: database of the entries.
> + * @forget: this is the last chance, so forget the entries that fail again.
> + *
> + * Only the entries that nobody holds a reference on are deleted.
> + */
> +void dsa_port_mdb_retry_del(struct dsa_port *dp, struct dsa_db db, bool forget)
> +{
> +	struct dsa_switch *ds = dp->ds;
> +	struct dsa_mac_addr *a, *tmp;
> +	int port = dp->index;
> +	int err;
> +
> +	mutex_lock(&dp->addr_lists_lock);
> +
> +	list_for_each_entry_safe(a, tmp, &dp->mdbs, list) {
> +		struct switchdev_obj_port_mdb mdb = {
> +			.obj.id = SWITCHDEV_OBJ_ID_PORT_MDB,
> +			.vid = a->vid,
> +		};
> +
> +		if (refcount_read(&a->refcount) || !dsa_db_equal(&a->db, &db))
> +			continue;
> +
> +		ether_addr_copy(mdb.addr, a->addr);
> +
> +		err = ds->ops->port_mdb_del(ds, port, &mdb, db);
> +		trace_dsa_mdb_del_hw(dp, mdb.addr, mdb.vid, &db, err);
> +		if (err && !forget)
> +			continue;
> +		if (err)
> +			dev_err(ds->dev,
> +				"port %d failed to delete %pM vid %d from mdb: %pe\n",
> +				port, mdb.addr, mdb.vid, ERR_PTR(err));
> +
> +		list_del(&a->list);
> +		kfree(a);
> +	}
> +
> +	mutex_unlock(&dp->addr_lists_lock);
> +}
> +
> +/* The hardware can lose the MDB entries of a VLAN that is deleted from a port.
> + * The driver does not tell, so let the next addition program them again.
> + */
> +static void dsa_port_mdb_vlan_deleted(struct dsa_port *dp, u16 vid)
> +{
> +	struct dsa_mac_addr *a;
> +
> +	mutex_lock(&dp->addr_lists_lock);
> +
> +	list_for_each_entry(a, &dp->mdbs, list)
> +		if (a->vid == vid)
> +			a->installed = false;
> +
> +	mutex_unlock(&dp->addr_lists_lock);
> +}
> +
>   static int dsa_port_do_fdb_add(struct dsa_port *dp, const unsigned char *addr,
>   			       u16 vid, struct dsa_db db)
>   {
> @@ -606,7 +679,7 @@ static int dsa_switch_mdb_add(struct dsa_switch *ds,
>   	if (!ds->ops->port_mdb_add)
>   		return -EOPNOTSUPP;
>   
> -	return dsa_port_do_mdb_add(dp, info->mdb, info->db);
> +	return dsa_port_do_mdb_add(dp, info->mdb, info->db, info->refresh);
>   }
>   
>   static int dsa_switch_mdb_del(struct dsa_switch *ds,
> @@ -632,7 +705,8 @@ static int dsa_switch_host_mdb_add(struct dsa_switch *ds,
>   
>   	dsa_switch_for_each_port(dp, ds) {
>   		if (dsa_port_host_address_match(dp, info->dp)) {
> -			err = dsa_port_do_mdb_add(dp, info->mdb, info->db);
> +			err = dsa_port_do_mdb_add(dp, info->mdb, info->db,
> +						  info->refresh);
>   			if (err)
>   				break;
>   		}
> @@ -661,6 +735,18 @@ static int dsa_switch_host_mdb_del(struct dsa_switch *ds,
>   	return err;
>   }
>   
> +/* Every switch that took an addition holds a reference for it, so the deletion
> + * must reach all of them: return an error through @info rather than stop the
> + * notifier chain with it.
> + */
> +static int dsa_mdb_del_save_err(struct dsa_notifier_mdb_info *info, int err)
> +{
> +	if (!info->err)
> +		info->err = err;
> +
> +	return 0;
> +}
> +
>   /* Port VLANs match on the targeted port and on all DSA ports */
>   static bool dsa_port_vlan_match(struct dsa_port *dp,
>   				struct dsa_notifier_vlan_info *info)
> @@ -763,6 +849,7 @@ static int dsa_port_do_vlan_del(struct dsa_port *dp,
>   	if (!(dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp))) {
>   		err = ds->ops->port_vlan_del(ds, port, vlan);
>   		trace_dsa_vlan_del_hw(dp, vlan, err);
> +		dsa_port_mdb_vlan_deleted(dp, vlan->vid);
>   
>   		return err;
>   	}
> @@ -783,6 +870,7 @@ static int dsa_port_do_vlan_del(struct dsa_port *dp,
>   
>   	err = ds->ops->port_vlan_del(ds, port, vlan);
>   	trace_dsa_vlan_del_hw(dp, vlan, err);
> +	dsa_port_mdb_vlan_deleted(dp, vlan->vid);
>   	if (err) {
>   		refcount_set(&v->refcount, 1);
>   		goto out;
> @@ -1028,12 +1116,14 @@ static int dsa_switch_event(struct notifier_block *nb,
>   		break;
>   	case DSA_NOTIFIER_MDB_DEL:
>   		err = dsa_switch_mdb_del(ds, info);
> +		err = dsa_mdb_del_save_err(info, err);
>   		break;
>   	case DSA_NOTIFIER_HOST_MDB_ADD:
>   		err = dsa_switch_host_mdb_add(ds, info);
>   		break;
>   	case DSA_NOTIFIER_HOST_MDB_DEL:
>   		err = dsa_switch_host_mdb_del(ds, info);
> +		err = dsa_mdb_del_save_err(info, err);
>   		break;
>   	case DSA_NOTIFIER_VLAN_ADD:
>   		err = dsa_switch_vlan_add(ds, info);
> @@ -1100,6 +1190,27 @@ int dsa_tree_notify(struct dsa_switch_tree *dst, unsigned long e, void *v)
>   	return notifier_to_errno(err);
>   }
>   
> +/**
> + * dsa_tree_notify_robust - Execute code for all switches, or undo it.
> + * @dst: collection of struct dsa_switch devices to notify.
> + * @e_up: event, must be of type DSA_NOTIFIER_*
> + * @e_down: event that undoes @e_up.
> + * @v: event-specific value, the same for both events.
> + *
> + * Like dsa_tree_notify(), but if a switch fails @e_up, the switches notified
> + * before it get @e_down. The switch that failed must have undone its own part.
> + */
> +int dsa_tree_notify_robust(struct dsa_switch_tree *dst, unsigned long e_up,
> +			   unsigned long e_down, void *v)
> +{
> +	struct raw_notifier_head *nh = &dst->nh;
> +	int err;
> +
> +	err = raw_notifier_call_chain_robust(nh, e_up, e_down, v);
> +
> +	return notifier_to_errno(err);
> +}
> +
>   /**
>    * dsa_broadcast - Notify all DSA trees in the system.
>    * @e: event, must be of type DSA_NOTIFIER_*
> diff --git a/net/dsa/switch.h b/net/dsa/switch.h
> index 5362ee9bfb68c..2fe9b0818ddd6 100644
> --- a/net/dsa/switch.h
> +++ b/net/dsa/switch.h
> @@ -72,6 +72,12 @@ struct dsa_notifier_mdb_info {
>   	const struct dsa_port *dp;
>   	const struct switchdev_obj_port_mdb *mdb;
>   	struct dsa_db db;
> +	/* The addition repeats one that holds its references already: program
> +	 * the hardware again, but do not take any more
> +	 */
> +	bool refresh;
> +	/* First error of a deletion, which does not stop the notifier chain */
> +	int err;

Drop the refresh comment here. The add path is the place to explain the refresh
policy. Keep the comment on err.

>   };
>   
>   /* DSA_NOTIFIER_LAG_* */
> @@ -115,7 +121,11 @@ struct dsa_notifier_conduit_state_info {
>   struct dsa_vlan *dsa_vlan_find(struct list_head *vlan_list,
>   			       const struct switchdev_obj_port_vlan *vlan);
>   
> +void dsa_port_mdb_retry_del(struct dsa_port *dp, struct dsa_db db, bool forget);
> +
>   int dsa_tree_notify(struct dsa_switch_tree *dst, unsigned long e, void *v);
> +int dsa_tree_notify_robust(struct dsa_switch_tree *dst, unsigned long e_up,
> +			   unsigned long e_down, void *v);
>   int dsa_broadcast(unsigned long e, void *v);
>   
>   int dsa_switch_register_notifier(struct dsa_switch *ds);
> diff --git a/net/dsa/trace.h b/net/dsa/trace.h
> index 83f3e5f784917..7aaee3dde49b3 100644
> --- a/net/dsa/trace.h
> +++ b/net/dsa/trace.h
> @@ -53,9 +53,11 @@ DECLARE_EVENT_CLASS(dsa_port_addr_op_hw,
>   		  __entry->vid, __entry->db_buf, __entry->err)
>   );
>   
> -/* Add unicast/multicast address to hardware, either on user ports
> - * (where no refcounting is kept), or on shared ports when the entry
> - * is first seen and its refcount is 1.
> +/* Add unicast/multicast address to hardware, either a unicast one on user
> + * ports (where no refcounting is kept for it), or when the entry is first
> + * seen and its refcount is 1. A multicast address is also added again when
> + * the bridge repeats the addition of a group, or when the hardware may not
> + * have the entry.
>    */
>   DEFINE_EVENT(dsa_port_addr_op_hw, dsa_fdb_add_hw,
>   	     TP_PROTO(const struct dsa_port *dp, const unsigned char *addr,
> @@ -67,8 +69,9 @@ DEFINE_EVENT(dsa_port_addr_op_hw, dsa_mdb_add_hw,
>   		      u16 vid, const struct dsa_db *db, int err),
>   	     TP_ARGS(dp, addr, vid, db, err));
>   
> -/* Delete unicast/multicast address from hardware, either on user ports or
> - * when the refcount on shared ports reaches 0
> +/* Delete unicast/multicast address from hardware, either a unicast one on user
> + * ports or when the refcount reaches 0. The deletion of a multicast address
> + * that failed is tried again when a port leaves the bridge.
>    */
>   DEFINE_EVENT(dsa_port_addr_op_hw, dsa_fdb_del_hw,
>   	     TP_PROTO(const struct dsa_port *dp, const unsigned char *addr,
> @@ -112,7 +115,9 @@ DECLARE_EVENT_CLASS(dsa_port_addr_op_refcount,
>   		  __entry->vid, __entry->db_buf, __entry->refcount)
>   );
>   
> -/* Bump the refcount of an existing unicast/multicast address on shared ports */
> +/* Bump the refcount of an existing unicast address on shared ports or
> + * multicast address on any port
> + */
>   DEFINE_EVENT(dsa_port_addr_op_refcount, dsa_fdb_add_bump,
>   	     TP_PROTO(const struct dsa_port *dp, const unsigned char *addr,
>   		      u16 vid, const struct dsa_db *db,
> @@ -125,8 +130,8 @@ DEFINE_EVENT(dsa_port_addr_op_refcount, dsa_mdb_add_bump,
>   		      const refcount_t *refcount),
>   	     TP_ARGS(dp, addr, vid, db, refcount));
>   
> -/* Drop the refcount of a multicast address that we still keep on
> - * shared ports
> +/* Drop the refcount of a unicast address that we still keep on shared ports or
> + * of a multicast address that we still keep on any port
>    */
>   DEFINE_EVENT(dsa_port_addr_op_refcount, dsa_fdb_del_drop,
>   	     TP_PROTO(const struct dsa_port *dp, const unsigned char *addr,
> @@ -170,8 +175,10 @@ DECLARE_EVENT_CLASS(dsa_port_addr_del_not_found,
>   		  __entry->addr, __entry->vid, __entry->db_buf)
>   );
>   
> -/* Attempt to delete a unicast/multicast address on shared ports for which
> - * the delete operation was called more times than the addition
> +/* Attempt to delete a unicast address on shared ports or a multicast address
> + * on any port for which the delete operation was called more times than the
> + * addition. A bridge membership that the port has not accepted is not deleted
> + * from it, so it does not show up here.
>    */
>   DEFINE_EVENT(dsa_port_addr_del_not_found, dsa_fdb_del_not_found,
>   	     TP_PROTO(const struct dsa_port *dp, const unsigned char *addr,
> 

