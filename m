Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878410;
	b=GIlczZe35jh2zLHwxzRHooelqYfw5ST5mIduywj/5tMPYk5uwcsA8+QSnrbA0lYUBS1o
	 zz8hngtygleepG3aPgfxmLX/4soImn7M2AHOTszWexWL15bq0bJ83uo2O1RlFWY+nEs2Q
	 A//fRX+5Tp3nofbnoF9VzUdFnkrxqJZrRsQJbt2gJJDcaqTrDKDRNcl3Ji4fplHMtp1tL
	 w6CC8D83sUOLwD+aXKFFAJWfp90O4T8+2X23DwOFF1NtiMXNhC4Jw2gsvZlf2L9zOtlnw
	 vDRQXK5mbW+Dh/4OPj8WGimEwxI/F4tKqQcQroQPXsvUslLNwLXl48qNTk7NjWPTP+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=R5h9xPRGIh84UH1M4LQg38Y+c4PgJkOJ3+dY3lIvtII=;
	b=Me7ZyeRImtrSWNVVUnxvQfX8qwO3OilJf1KbEJc9vDsu255eW+8+zcPShdpO6VWOiY/f
	 KZURc716U2jl+ljOIsIcmNEaeHT2y87YdJ+2vVfPXvr7MA4P6KlknFMlMRUMGd+cL9F23
	 RLylIDdbaWMGymTCNcZu45dSfIek50RHPMUMxLBgoISRXnOSuTtddv4AIQ//OpI7WYMgj
	 2jC8xNCe+s8yMaXHlJ0m231KjB8DHRs46A3jLfecsvPHTT97WJ9iEn0ILC5OYrdWFMB5P
	 B7Ds1PI+udo6Y+SQV/RVMU3/RqqmPL432rJhx4tzCHWo4QI+VukT7m5tKDdo4bdaE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=GZxv4huK;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F83D606A684
	for <bridge@lists.linux.dev>; Sat,  2 Jan 2027 08:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F83D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=GZxv4huK
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so12101085e9.0
        for <bridge@lists.linux.dev>; Sat, 02 Jan 2027 00:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798878409; x=1799483209; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5h9xPRGIh84UH1M4LQg38Y+c4PgJkOJ3+dY3lIvtII=;
        b=GZxv4huKBOPot4zixuo+bE6tLRxsJ4mC3Eehazuw4QR+G8i1I5ie+GDJGc0JdOpYoR
         ijgHObiIJwG7GLuBdCdy0jGJQbWlr1feJrPQO6ufrkBAkBY60deqD945sXEw6QsHU2D+
         GyZZ7MmRDQHKobCUIwrODTvCrCXHe6d4NYVii+Hyz+uaJBCNPOiSyK8df8bfXoZ2Zy6k
         OvZdyKlfSdYiEmtHEbod+zLE/Zr17zhJK7ljKAbrJx47O63MajlF6P+HD3aIUHQ2E+wZ
         FG0eb1cwAPyIYDoLYytbUyA+e+gAinNSFdXlXzltHuzEa1NUL9/+JWJaLS15FB+2cKsd
         C5tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878409; x=1799483209;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5h9xPRGIh84UH1M4LQg38Y+c4PgJkOJ3+dY3lIvtII=;
        b=U6SC6ZqkuRAoGRcGFnlemHObM/3Ny9FtHpttaZq34M5WTi0QFETbWxbC/sE32bBz/h
         nO8YJ8+LUjjePW+19FDNwOoX8PxOQSiBYPo5jCy2TPwhTzDAga53+qD3AAUj0fM43BE1
         evvLn0LyRTLembkaETavz93Pvb/30QCBNPJM1OaFoemcsKr6gEy4ZrfRyD3O4nWOmCQJ
         Ge6oRAzCKcuw1rRb/GwnA+FWWO0zqeTIzaIIIkOtPGiHrnWZChvWODbNA18okx1cXWlq
         pxlhLsSLmLySkxnDiHuJ2Vv67f9WpmCbslrMcXhJJi9S1cUJYvxLLLgu9D4Xtw3Z1cyR
         AsFA==
X-Forwarded-Encrypted: i=1; AL+hErGyUhFU2OvCkPLzDMNWFA2HXmlgHaV66eBQqhETIrecpCH4HEEQSOuuTtfxwrx3nrkv5ePt5wA=@lists.linux.dev
X-Gm-Message-State: AB4q+uGKSlJZbIFY7oWjPnFKtDlZazfU69nYDdUFWDILTcpiqOxKCCAr
	CBtSCB9+yu7Ip6rLxhDzistOLAoPvdm+hGYpMpdPGCmXEbwdjMgLKR2y95V/xOLeIpA=
X-Gm-Gg: AZFdTZcml/eKuH3OK+JZot3IdTaCBVqQ7CfrU665YwrG9VumTyco6vnBMMX0C2tduLe
	WjXgrvUIAGb32XyQJBaKAhko2YG1756n7SCSuUfHI45P2y4Iwg4gMx9FjXcnkQe+EA4lWbDpDuZ
	yWCTZ3PpYsy64EVZr476s5aYF4HyQYj6GDHomNGH/ZlE92TlUzHJneTpJgazaVs40aPfyv0Spnr
	YOgO4nIxTuxU/LNRTHP2Ll56so543DwMlBD/TKneb2kNxaDkvs6n5WLnlO3iA+1R44GcUviwEbS
	F+/L7fNXl1wPH93pj7aoZliRq54PdxMJoL1wpSh4+OkY07igTFUJxOS/plrLoxWWwAaRVZbvNX+
	Ho/nc7gqpiTZ6Wt9XVoWFOJ1lm6pzDsVkTnVKX1VxHA3cQaVzULA+ea4AQrygYGg3HwNiWWiG5W
	R8AH78JccHM4pdhFUYlQLWk2eWg/Zzza+0TykV4RYMSeX9EmGgSQ/jrwBCNOuMgKnar7pGBxz8S
	APQKHWej4J+HHrqLpmNQpO3TM79s7+k8EHl5ku8Wfe9GZDjQz/luW50zLAH6EuJ4Fj0aRqXTBRK
	MZLjzHkKhM7+y9rEqXGt9ZNeQx7lYWux8W8nbds8YM1GalgedVaDjy+Vhd9PrUdtHPRyBeJK/hV
	0ot7LvZYRpFqJXS803Nm5vqYh
X-Received: by 2002:a05:600c:6a90:b0:4bd:b9c9:550 with SMTP id 5b1f17b1804b1-4bdcf8bfdbfmr382996625e9.33.1798878408742;
        Sat, 02 Jan 2027 00:26:48 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm1105109815e9.5.2027.01.02.00.26.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 00:26:48 -0800 (PST)
Message-ID: <f91559d4-dca5-43e2-a1b9-8bd3cf420851@blackwall.org>
Date: Sat, 2 Jan 2027 10:26:46 +0200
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
Subject: Re: [PATCH net-next v4 3/3] net: dsa: index port MDB entries in an
 rhashtable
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
 <20270101-mdb-pair-v4-3-d83b0911ad3f@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20270101-mdb-pair-v4-3-d83b0911ad3f@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/01/2027 00:08, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> DSA looks up the MDB entries of a port, and the bridge memberships of a
> user port, by walking a list. The bridge replays the deletions for a port
> that leaves it in the reverse order of the additions, so each of them
> walks both lists to the end, under rtnl_lock. An addition walks them to
> the end too, as it finds nothing. A bridge can have thousands of groups,
> and the time for all of them grows with the square of their number.
> 
> Look both up in rhashtables: the entries by MAC address, VID and database,
> and the memberships by cookie. Keep the lists for the walks over all
> entries, such as the one in dsa_mdb_present_in_other_db(), which looks for
> an address in any database. What is counted and when the driver is called
> does not change.
> 
> The key of an entry includes a struct dsa_db, which cannot be hashed as a
> whole: it is a union with padding, and struct dsa_bridge in it has a
> refcount that changes from one call to another. Hash and compare only the
> members that dsa_db_equal() looks at.
> 
> Insert into the tables before calling the driver, as the insertion can
> fail.
> 
> Time in br_switchdev_mdb_replay() under rtnl_lock in an arm64 virtme-ng
> VM (TCG, dsa_loop with no-op port_mdb_add/del ops, median of 3 runs via
> function_graph) when a port joins a bridge with N host groups (replay)
> and when a port with N port groups leaves it (teardown), with patch 2
> only (list) and with this patch (rhashtable):
> 
>    groups   replay (list / rht)      teardown (list / rht)
>    ------   ----------------------   ----------------------
>        16      2.5 ms /   2.4 ms        1.3 ms /   2.4 ms
>       256     28.7 ms /  17.1 ms        8.2 ms /  14.7 ms
>      1024     63.7 ms /  64.4 ms       39.2 ms /  55.9 ms
>      4096    383.7 ms / 236.9 ms      311.7 ms / 200.7 ms
>      8192   2230.3 ms / 490.0 ms     1132.5 ms / 395.5 ms
> 

VLAN deletion still scans the entire port mdb per vid with rtnl held.
The replay and teardown measurements don't cover the cost of deleting a
range of VLANs while mdb entries remain. Please measure the rtnl hold time
for that case before and after the series.

> With the hash tables both paths scale linearly with the number of groups,
> cutting the RTNL hold time at 8192 groups by 4.6x on replay and 2.9x on
> teardown. Under TCG emulation the per-lookup constant of rhashtable makes
> it slightly slower below ~1024 entries, where absolute times are still
> tens of milliseconds.
> 
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>   include/net/dsa.h |  14 +++++---
>   net/dsa/dsa.c     |  20 +++++++++++
>   net/dsa/port.c    |  36 ++++++++++++++-----
>   net/dsa/port.h    |   1 +
>   net/dsa/switch.c  | 103 ++++++++++++++++++++++++++++++++++++++++++++++++++----
>   net/dsa/switch.h  |   1 +
>   6 files changed, 156 insertions(+), 19 deletions(-)
> 
> diff --git a/include/net/dsa.h b/include/net/dsa.h
> index 9d9a398c05dd3..31bb9e7721ccd 100644
> --- a/include/net/dsa.h
> +++ b/include/net/dsa.h
> @@ -11,6 +11,7 @@
>   #include <linux/if_ether.h>
>   #include <linux/list.h>
>   #include <linux/notifier.h>
> +#include <linux/rhashtable-types.h>
>   #include <linux/timer.h>
>   #include <linux/workqueue.h>
>   #include <linux/of.h>
> @@ -327,13 +328,16 @@ struct dsa_port {
>   	struct mutex		addr_lists_lock;
>   	struct list_head	fdbs;
>   	struct list_head	mdbs;
> +	/* The entries of @mdbs by address, VID and database */
> +	struct rhashtable	mdb_ht;

Drop this comment. The hash and compare callbacks define the key.

>   
> -	/* The bridge MDB memberships that this port has accepted. Each holds
> -	 * one reference on @mdbs of this port or, for a host join, of the CPU
> -	 * port, and of the DSA links on the way. Valid only on user ports,
> -	 * under rtnl_lock.
> +	/* The bridge MDB memberships that this port has accepted, and the same
> +	 * by cookie. Each holds one reference on @mdbs of this port or, for a
> +	 * host join, of the CPU port, and of the DSA links on the way. Valid
> +	 * only on user ports, under rtnl_lock.
>   	 */
>   	struct list_head	bridge_mdbs;
> +	struct rhashtable	bridge_mdb_ht;
>   
>   	struct mutex		vlans_lock;
>   	union {
> @@ -391,6 +395,8 @@ struct dsa_mac_addr {
>   	 */
>   	bool installed;
>   	struct list_head list;
> +	/* Used only on dsa_port::mdbs */
> +	struct rhash_head ht_node;
>   	struct dsa_db db;
>   };
>   
> diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
> index 09d7104aa3b9d..b099cd03fede6 100644
> --- a/net/dsa/dsa.c
> +++ b/net/dsa/dsa.c
> @@ -13,6 +13,7 @@
>   #include <linux/list.h>
>   #include <linux/module.h>
>   #include <linux/netdevice.h>
> +#include <linux/rhashtable.h>
>   #include <linux/slab.h>
>   #include <linux/rtnetlink.h>
>   #include <linux/of.h>
> @@ -1097,6 +1098,12 @@ static struct dsa_port *dsa_port_touch(struct dsa_switch *ds, int index)
>   	if (!dp)
>   		return NULL;
>   
> +	if (dsa_port_mdb_ht_init(dp))
> +		goto err_free_port;
> +
> +	if (dsa_port_bridge_mdb_ht_init(dp))
> +		goto err_destroy_mdb_ht;
> +
>   	dp->ds = ds;
>   	dp->index = index;
>   
> @@ -1110,6 +1117,12 @@ static struct dsa_port *dsa_port_touch(struct dsa_switch *ds, int index)
>   	list_add_tail(&dp->list, &dst->ports);
>   
>   	return dp;
> +
> +err_destroy_mdb_ht:
> +	rhashtable_destroy(&dp->mdb_ht);
> +err_free_port:
> +	kfree(dp);
> +	return NULL;
>   }
>   
>   static int dsa_port_parse_user(struct dsa_port *dp, const char *name)
> @@ -1507,6 +1520,13 @@ static void dsa_switch_release_ports(struct dsa_switch *ds)
>   			kfree(a);
>   		}
>   
> +		/* Stops the resizing, which looks at the entries, before they
> +		 * are freed
> +		 */
> +		rhashtable_destroy(&dp->mdb_ht);
> +		/* Emptied when the port left its last bridge */
> +		rhashtable_destroy(&dp->bridge_mdb_ht);
> +
>   		list_for_each_entry_safe(a, tmp, &dp->mdbs, list) {
>   			dev_info(ds->dev,
>   				 "Cleaning up multicast address %pM vid %u from port %d\n",
> diff --git a/net/dsa/port.c b/net/dsa/port.c
> index f07a049587866..355f540f7f92d 100644
> --- a/net/dsa/port.c
> +++ b/net/dsa/port.c
> @@ -11,6 +11,7 @@
>   #include <linux/notifier.h>
>   #include <linux/of_mdio.h>
>   #include <linux/of_net.h>
> +#include <linux/rhashtable.h>
>   #include <linux/rtnetlink.h>
>   
>   #include "dsa.h"
> @@ -436,6 +437,7 @@ static void dsa_port_switchdev_unsync_attrs(struct dsa_port *dp,
>    * tells which of them holds a reference on it.
>    */
>   struct dsa_bridge_mdb {
> +	struct rhash_head ht_node;
>   	struct list_head list;
>   	u64 cookie;
>   	unsigned char addr[ETH_ALEN];
> @@ -443,16 +445,23 @@ struct dsa_bridge_mdb {
>   	bool host;
>   };
>   
> +static const struct rhashtable_params dsa_bridge_mdb_rht_params = {
> +	.head_offset = offsetof(struct dsa_bridge_mdb, ht_node),
> +	.key_offset = offsetof(struct dsa_bridge_mdb, cookie),
> +	.key_len = sizeof_field(struct dsa_bridge_mdb, cookie),
> +	.automatic_shrinking = true,
> +};
> +
> +int dsa_port_bridge_mdb_ht_init(struct dsa_port *dp)
> +{
> +	return rhashtable_init(&dp->bridge_mdb_ht, &dsa_bridge_mdb_rht_params);
> +}
> +
>   static struct dsa_bridge_mdb *dsa_port_bridge_mdb_find(struct dsa_port *dp,
>   						       u64 cookie)
>   {
> -	struct dsa_bridge_mdb *entry;
> -
> -	list_for_each_entry(entry, &dp->bridge_mdbs, list)
> -		if (entry->cookie == cookie)
> -			return entry;
> -
> -	return NULL;
> +	return rhashtable_lookup_fast(&dp->bridge_mdb_ht, &cookie,
> +				      dsa_bridge_mdb_rht_params);
>   }
>   
>   static struct dsa_db dsa_port_bridge_mdb_db(const struct dsa_port *dp)
> @@ -509,10 +518,16 @@ static int dsa_port_bridge_mdb_add(struct dsa_port *dp,
>   	entry->vid = mdb->vid;
>   	entry->host = host;
>   
> +	/* Can fail, so do it while there is nothing to undo in the drivers */
> +	err = rhashtable_insert_fast(&dp->bridge_mdb_ht, &entry->ht_node,
> +				     dsa_bridge_mdb_rht_params);
> +	if (err)
> +		goto err_free;
> +
>   	if (host) {
>   		err = dev_mc_add(conduit, mdb->addr);
>   		if (err)
> -			goto err_free;
> +			goto err_remove;
>   	}
>   
>   	err = dsa_port_notify_robust(dp, e_up, e_down, &info);
> @@ -526,6 +541,9 @@ static int dsa_port_bridge_mdb_add(struct dsa_port *dp,
>   err_mc_del:
>   	if (host)
>   		dev_mc_del(conduit, mdb->addr);
> +err_remove:
> +	rhashtable_remove_fast(&dp->bridge_mdb_ht, &entry->ht_node,
> +			       dsa_bridge_mdb_rht_params);
>   err_free:
>   	kfree(entry);
>   	return err;
> @@ -558,6 +576,8 @@ static int dsa_port_bridge_mdb_del(struct dsa_port *dp,
>   	/* The membership ends here in any case. A port whose driver fails keeps
>   	 * the entry without references, see dsa_port_mdb_retry_del().
>   	 */
> +	rhashtable_remove_fast(&dp->bridge_mdb_ht, &entry->ht_node,
> +			       dsa_bridge_mdb_rht_params);
>   	list_del(&entry->list);
>   	kfree(entry);
>   
> diff --git a/net/dsa/port.h b/net/dsa/port.h
> index f7584b4f62cc3..0baefda6fccc6 100644
> --- a/net/dsa/port.h
> +++ b/net/dsa/port.h
> @@ -63,6 +63,7 @@ int dsa_port_lag_fdb_add(struct dsa_port *dp, const unsigned char *addr,
>   int dsa_port_lag_fdb_del(struct dsa_port *dp, const unsigned char *addr,
>   			 u16 vid);
>   int dsa_port_fdb_dump(struct dsa_port *dp, dsa_fdb_dump_cb_t *cb, void *data);
> +int dsa_port_bridge_mdb_ht_init(struct dsa_port *dp);
>   int dsa_port_mdb_add(struct dsa_port *dp,
>   		     const struct switchdev_obj_port_mdb *mdb);
>   int dsa_port_mdb_del(struct dsa_port *dp,
> diff --git a/net/dsa/switch.c b/net/dsa/switch.c
> index 299bffcd94cc7..d18aa70279992 100644
> --- a/net/dsa/switch.c
> +++ b/net/dsa/switch.c
> @@ -6,10 +6,13 @@
>    *	Vivien Didelot <vivien.didelot@savoirfairelinux.com>
>    */
>   
> +#include <linux/hash.h>
>   #include <linux/if_bridge.h>
> +#include <linux/jhash.h>
>   #include <linux/netdevice.h>
>   #include <linux/notifier.h>
>   #include <linux/if_vlan.h>
> +#include <linux/rhashtable.h>
>   #include <net/switchdev.h>
>   
>   #include "dsa.h"
> @@ -164,6 +167,78 @@ static struct dsa_mac_addr *dsa_mac_addr_find(struct list_head *addr_list,
>   	return NULL;
>   }
>   
> +struct dsa_mdb_key {
> +	const unsigned char *addr;
> +	u16 vid;
> +	const struct dsa_db *db;
> +};
> +
> +/* Hash only what dsa_db_equal() compares: the rest of struct dsa_db, such as
> + * the refcount in struct dsa_bridge, can differ between equal databases.
> + */
> +static u32 dsa_mdb_hash(const unsigned char *addr, u16 vid,
> +			const struct dsa_db *db, u32 seed)
> +{
> +	u32 id = 0;
> +
> +	if (db->type == DSA_DB_PORT)
> +		id = hash_ptr(db->dp, 32);
> +	else if (db->type == DSA_DB_BRIDGE)
> +		id = db->bridge.num;
> +
> +	return jhash_3words(vid, db->type, id, jhash(addr, ETH_ALEN, seed));
> +}
> +
> +static u32 dsa_mdb_key_hashfn(const void *data, u32 len, u32 seed)
> +{
> +	const struct dsa_mdb_key *key = data;
> +
> +	return dsa_mdb_hash(key->addr, key->vid, key->db, seed);
> +}
> +
> +static u32 dsa_mdb_obj_hashfn(const void *data, u32 len, u32 seed)
> +{
> +	const struct dsa_mac_addr *a = data;
> +
> +	return dsa_mdb_hash(a->addr, a->vid, &a->db, seed);
> +}
> +
> +static int dsa_mdb_obj_cmpfn(struct rhashtable_compare_arg *arg,
> +			     const void *obj)
> +{
> +	const struct dsa_mdb_key *key = arg->key;
> +	const struct dsa_mac_addr *a = obj;
> +
> +	return !ether_addr_equal(a->addr, key->addr) || a->vid != key->vid ||
> +	       !dsa_db_equal(&a->db, key->db);
> +}
> +
> +static const struct rhashtable_params dsa_mdb_rht_params = {
> +	.head_offset = offsetof(struct dsa_mac_addr, ht_node),
> +	.hashfn = dsa_mdb_key_hashfn,
> +	.obj_hashfn = dsa_mdb_obj_hashfn,
> +	.obj_cmpfn = dsa_mdb_obj_cmpfn,
> +	.automatic_shrinking = true,
> +};
> +
> +int dsa_port_mdb_ht_init(struct dsa_port *dp)
> +{
> +	return rhashtable_init(&dp->mdb_ht, &dsa_mdb_rht_params);
> +}
> +
> +static struct dsa_mac_addr *
> +dsa_port_mdb_find(struct dsa_port *dp, const struct switchdev_obj_port_mdb *mdb,
> +		  const struct dsa_db *db)
> +{
> +	struct dsa_mdb_key key = {
> +		.addr = mdb->addr,
> +		.vid = mdb->vid,
> +		.db = db,
> +	};
> +
> +	return rhashtable_lookup_fast(&dp->mdb_ht, &key, dsa_mdb_rht_params);
> +}
> +
>   /* With @refresh, the caller holds a reference already and does not get another
>    * one, but the driver programs the entry again. An error leaves the references
>    * as they were.
> @@ -179,7 +254,7 @@ static int dsa_port_do_mdb_add(struct dsa_port *dp,
>   
>   	mutex_lock(&dp->addr_lists_lock);
>   
> -	a = dsa_mac_addr_find(&dp->mdbs, mdb->addr, mdb->vid, db);
> +	a = dsa_port_mdb_find(dp, mdb, &db);
>   	if (a) {
>   		if (refresh || !a->installed) {
>   			err = ds->ops->port_mdb_add(ds, port, mdb, db);
> @@ -211,18 +286,29 @@ static int dsa_port_do_mdb_add(struct dsa_port *dp,
>   		goto out;
>   	}
>   
> +	ether_addr_copy(a->addr, mdb->addr);
> +	a->vid = mdb->vid;
> +	a->db = db;
> +	refcount_set(&a->refcount, 1);
> +	a->installed = true;
> +
> +	/* Can fail, so do it while there is nothing to undo in the driver */
> +	err = rhashtable_insert_fast(&dp->mdb_ht, &a->ht_node,
> +				     dsa_mdb_rht_params);
> +	if (err) {
> +		kfree(a);
> +		goto out;
> +	}
> +
>   	err = ds->ops->port_mdb_add(ds, port, mdb, db);
>   	trace_dsa_mdb_add_hw(dp, mdb->addr, mdb->vid, &db, err);
>   	if (err) {
> +		rhashtable_remove_fast(&dp->mdb_ht, &a->ht_node,
> +				       dsa_mdb_rht_params);
>   		kfree(a);
>   		goto out;
>   	}
>   
> -	ether_addr_copy(a->addr, mdb->addr);
> -	a->vid = mdb->vid;
> -	a->db = db;
> -	refcount_set(&a->refcount, 1);
> -	a->installed = true;
>   	list_add_tail(&a->list, &dp->mdbs);
>   
>   out:
> @@ -246,7 +332,7 @@ static int dsa_port_do_mdb_del(struct dsa_port *dp,
>   
>   	mutex_lock(&dp->addr_lists_lock);
>   
> -	a = dsa_mac_addr_find(&dp->mdbs, mdb->addr, mdb->vid, db);
> +	a = dsa_port_mdb_find(dp, mdb, &db);
>   	if (!a) {
>   		trace_dsa_mdb_del_not_found(dp, mdb->addr, mdb->vid, &db);
>   		err = -ENOENT;
> @@ -268,6 +354,7 @@ static int dsa_port_do_mdb_del(struct dsa_port *dp,
>   		goto out;
>   	}
>   
> +	rhashtable_remove_fast(&dp->mdb_ht, &a->ht_node, dsa_mdb_rht_params);
>   	list_del(&a->list);
>   	kfree(a);
>   
> @@ -314,6 +401,8 @@ void dsa_port_mdb_retry_del(struct dsa_port *dp, struct dsa_db db, bool forget)
>   				"port %d failed to delete %pM vid %d from mdb: %pe\n",
>   				port, mdb.addr, mdb.vid, ERR_PTR(err));
>   
> +		rhashtable_remove_fast(&dp->mdb_ht, &a->ht_node,
> +				       dsa_mdb_rht_params);
>   		list_del(&a->list);
>   		kfree(a);
>   	}
> diff --git a/net/dsa/switch.h b/net/dsa/switch.h
> index 2fe9b0818ddd6..1e2babdd706ff 100644
> --- a/net/dsa/switch.h
> +++ b/net/dsa/switch.h
> @@ -121,6 +121,7 @@ struct dsa_notifier_conduit_state_info {
>   struct dsa_vlan *dsa_vlan_find(struct list_head *vlan_list,
>   			       const struct switchdev_obj_port_vlan *vlan);
>   
> +int dsa_port_mdb_ht_init(struct dsa_port *dp);
>   void dsa_port_mdb_retry_del(struct dsa_port *dp, struct dsa_db db, bool forget);
>   
>   int dsa_tree_notify(struct dsa_switch_tree *dst, unsigned long e, void *v);
> 

