Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862412;
	b=gp2uVBivJCtBmMBbhbolA/nPzPf8UQdoHuRMLs5fXbekO9W/+QSLZzvf+xFFvtTmxREe
	 jxumcINXDFUGbIa9Jut/tFCDzLH47SXNgX2f+hV6Y1RiB1DY5xq4ONGI11uihFx+rMgEq
	 vXYi1zOlnR2RZyG7vGxqEFYCFQn5z41v6wrFm/kJFoqZ/XMhnSv6ARRXsGHqxEIQ4weuJ
	 kUd9GaIj7N6nOU71agCaa6FM92+kY/m7QY9R2psvHXj517BzuOa40bUJEsGY+DZrrkwsA
	 Hpy04y1ZqfYXcvpto86U8286QKS1JdSGqkpWw3Pwlt3vp9TZxtYp7DFHuzMbMRfXKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862412;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Gh6nEBUr/f9V/NrenlJBP00fkoXo6sFAETq19br3A74=;
	b=qNeXir3ysdPwRIeR9EQ+xEk3QZX8LgjBPp7fOfsSa5gpVqpdf2TQmnExaxqndKM3iCIY
	 S3OYBy6Mf9znxZqV5iYRh7+7pp2JsFPtUA0BUMEzrGVxH21xogkPKFkfNi07hjz0JyvTO
	 41Ni4grSsOmctFL8L4AKrNbKfEW41h7z0idXHpHVdkuXWWX//JsENZklPDA7y6YpFs+xf
	 bIbqdK5JlnEiK3kgrGUwLirE9CDMug375ZB88mj2Bd5NajzPpPAU0VwHl2o3lanBvKIhb
	 AJ0AovZ4zKtRNh5OKq1nxOOnmcb/lDHxwxa5x116d2TWtiBOz/Ah/8c354mCghUXCYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CMbwq/o5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10157606A31A;
	Thu, 10 Dec 2026 00:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMbwq/o5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8446B1F0092B;
	Thu, 10 Dec 2026 00:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862411;
	bh=Gh6nEBUr/f9V/NrenlJBP00fkoXo6sFAETq19br3A74=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CMbwq/o550BBsVPNSrQWTYtXamBNqzA8DnOnE74V2zHFbr6+oHTG9puxG7RwTrzCW
	 U4IaYe0eKx7q+eSUax0ucMUoU0cOBMWIaFj+v7mnCiHknTfWhyI+1bzKApQwMleCdI
	 mAWQYbzEjZ32xhajuSlh3iJ5X84eDKvGsNo8pDrBx6jHfjqDwjwTCPnqN3dWDVuiZ3
	 FJYgO/4mYcYPPcxfwLkQ22PZMeavPdeKt16UmE4kGXVEPPrh28nQI2Lp7nprdMX22b
	 PW/fV7nXN3B8DbGIcLECtUbMRUp2tkycOgtgw+y4/4o6gwia3ID3KvUOYoCmMnEe14
	 39XVVtJvFBZIg==
Subject: Re: [PATCH net v4 2/3] net: dsa: hold the device a queued FDB event
 is reported to
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org,
 bridge@lists.linux.dev, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 razor@blackwall.org, idosch@nvidia.com, alvin.sipraga@analog.com,
 f.fainelli@gmail.com, tobias@waldekranz.com, linusw@kernel.org,
 paweldembicki@gmail.com
Date: Thu, 10 Dec 2026 00:26:50 +0000
Message-ID: <179686241003.3148.3014937327432434219@kernel.org>
In-Reply-To: <20261206092438.95580-3-julius@bairaktaris.de>
References: <20261206092438.95580-3-julius@bairaktaris.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In net/dsa/user.c, dsa_user_fdb_event() now calls netdev_hold()
  on orig_dev for every queued SWITCHDEV_FDB_ADD_TO_DEVICE work.

--

net: dsa: hold the device a queued FDB event is reported to

This patch takes a netdev reference on orig_dev for every queued
SWITCHDEV_FDB_ADD_TO_DEVICE work in dsa_user_fdb_event(). The work
function dsa_user_switchdev_event_work() drops the reference after the
switch has been programmed. This fixes a use-after-free when a foreign
bridge port is unregistered while an added FDB entry for it is still
queued on the DSA workqueue.

> diff --git a/net/dsa/user.c b/net/dsa/user.c
> index 81f0d3901209f..8b7e56416017c 100644
> --- a/net/dsa/user.c
> +++ b/net/dsa/user.c

[ ... ]

> @@ -3697,6 +3698,7 @@ static void dsa_user_switchdev_event_work(struct work_struct *work)
>  	}
>  
>  out:
> +	netdev_put(switchdev_work->orig_dev, &switchdev_work->orig_dev_tracker);
>  	kfree(switchdev_work);
>  }
>  
> @@ -3774,7 +3776,14 @@ static int dsa_user_fdb_event(struct net_device *dev,
>  	INIT_WORK(&switchdev_work->work, dsa_user_switchdev_event_work);
>  	switchdev_work->event = event;
>  	switchdev_work->dev = dev;
> -	switchdev_work->orig_dev = orig_dev;
> +	/* The work reports an added entry to orig_dev, which can be a foreign
> +	 * bridge port that is unregistered before the work runs
> +	 */
> +	if (event == SWITCHDEV_FDB_ADD_TO_DEVICE) {
> +		switchdev_work->orig_dev = orig_dev;
> +		netdev_hold(orig_dev, &switchdev_work->orig_dev_tracker,
> +			    GFP_ATOMIC);
> +	}

[Severity: Low]

Could this make unregistering a foreign bridge port wait for the whole
DSA workqueue backlog?

All FDB works go to one global ordered workqueue:

net/dsa/dsa.c:dsa_schedule_work() {
	return queue_work(dsa_owq, work);
}

dsa_owq is created with alloc_ordered_workqueue("dsa_ordered",
WQ_MEM_RECLAIM). The reference taken here is only dropped after every FDB
work queued ahead of it has finished its FDB write over MDIO or SPI. That
includes works for any port.

With ds->assisted_learning_on_cpu_port set, the bridge queues one ADD
work for each source MAC it learns on a foreign port, such as a WLAN or
veth interface. A host on that segment can make the backlog longer by
sending frames with many random source MACs. The bridge's default
fdb_max_learned of 0 does not limit learning.

When the foreign port is then deleted, the unregister path
netdev_run_todo()->netdev_wait_allrefs_any() blocks. It stays blocked
until the queue drains up to that port's last pending ADD work. After 10
seconds it prints "unregister_netdevice: waiting for X to become free".
Netns teardown and callers of rtnl_lock_unregistering() would be delayed
in the same way.

The v4 changelog measured deleting a port whose own additions were not
queued (0.05 to 0.10 s). Does that cover the case where the deleted
port's own ADD works are at the end of a long backlog?

The wait is bounded. Once the port leaves the bridge, no new ADD works
can be queued for it, and RTNL is not held while waiting. The same
backlog already stalls DSA's own flushes under RTNL in
dsa_port_bridge_leave(). Still, before this patch, unregistering a
foreign port never had to wait for the DSA queue.

>  
>  	ether_addr_copy(switchdev_work->addr, fdb_info->addr);
>  	switchdev_work->vid = fdb_info->vid;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206092438.95580-1-julius%40bairaktaris.de
