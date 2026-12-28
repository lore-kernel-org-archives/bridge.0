Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471605;
	b=0DXMqYLzfw49UDBxMlVokeImFkBUr4AIkDmrW4p9LA5Bn4DwUASNJmwwIVr1ir/GKSfz
	 E8SSHhN6brO0vE6PtexnvJ7vTVvxGJR/0MAAko2uyG47Lp6vWajGmEZjJU+0bcTIHBGdn
	 Sij5XpiAEkkNBASXYAA/wfYMchSyi/3kKQ/fyxR9vYfdQT7sxf34rSc9pyrWNnRnI2Qez
	 QagMRkJKSgYTsK12DCT3TlT9dCXqzjzF0jYOXc/VMNtlqzarruRyvio+ofmkhVclGbRLy
	 vbrj0UdWCXgCMFBmhGhqwHeIoTDuoa0aE5qeKQp68i221f1C4kQ7Xtk/FsY7aZWgKmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MHZ/3sHRWFUUp690Q+gVHQOyUY+Dx0gxm3vFWJQnPyw=;
	b=UxNCsBsGioDmTvPwXEEs7BISLGERa+ad0uTvW6cOVkK1Q/OcrtYyasoLzSNjzrVnYm5g
	 iJlQ2XdMVucoGIF/VMGTO3YDRiGoEszNxg1zFxGoaN50G2AZt35KcKocwwShd+JjjOv17
	 7P1fU86gR7053Cbpw49hyDP5OKuIqVwbCRJHVGjzaaDrQ1oy2g0vNOVVQE6OuPc1z0Na+
	 x2RBodn4KpL8U0Da8LhG8MLn/2BtY41yAd5SKqblq0xGcKxEypOpRY+LD0VPdI2+ylxna
	 vfUiD5afLYftfnBX8Z7Ti7OGZ536A+qRC1qfdbZ56QOy046lggv6by7ArFeZRHsAh+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=CPH08w36;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1611606A31F
	for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 15:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1611606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=CPH08w36
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so50491505e9.1
        for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 07:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798471603; x=1799076403; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHZ/3sHRWFUUp690Q+gVHQOyUY+Dx0gxm3vFWJQnPyw=;
        b=CPH08w36XnW2G53j1+wfFUFTs/WULiK/DLtp0an75TOqbtadhuosacY/3JvL2BNkKg
         bjRHVsPVILkW+/6+OhKMeOggcAyBzRpRtXXwmXYqYXfaNoA37BG7hW3Q1jvri8riMguN
         MJ+r9/dJvK8QkBDoJF9koXB7kk11G8mbfRk4IePCOX3jr9/iWefTiZocHR2L5hA1uc4f
         rvbaFapYQxJBzX7JVA7BkaSB2MCbAI+wPqxDrB9Xsi+FI005gAUG+/tG4m6k5+s98Zhp
         T4kc4hw4vt/qrAFuC5hV7BS4lKghZzSI9rslYS0LXBiioC76+w3NsIvd9Ajt6Ckk5qNb
         sBvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471603; x=1799076403;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHZ/3sHRWFUUp690Q+gVHQOyUY+Dx0gxm3vFWJQnPyw=;
        b=Xcr36F30M72GACf31bhrPBJsiu0xFCohQer+q2yiDbUaBQWhpFd2rYmeYHWkJi9R3R
         TtZhWJnCJbVd4sSiEYrf8lumKHhW8Bj74V9pCcwV3LHE0RcPCujwr7Et/ozoO9lwPAI/
         sPVvRWFRt6Ae31dm9h1C5o7erZpGc+XIcOdY8qzdMTGFZRYrh8gsUAIUU3Whe9qcwICm
         ZYOQHVLttALu9W4ojhlj0ljIXf1+gw1OdZfzpMq3cBgaxoloRdkUlXlwrn5N/bfOZRKP
         IcmD0uPktDTA07Rac1hbRxFl8MwqyJuW0fQ0DWbRUd0rB8wkQ4xRA+LZFbxSxVPGJj0h
         rmKQ==
X-Gm-Message-State: AB4q+uGDKO6udMxoRbkrfIrU/npe2LwLdwPBfELcsATjb+rkzQi0KKU3
	hXeEacwKtK3OEGyYFCgY+RcKDPxwKSVNGEl1aLK2msjGoQZSAucrLdkugIwgIuSnFrc=
X-Gm-Gg: AZFdTZds5iqP1O+qEsTUxaMRApOWmFKvPsQkov4r/tJZ9m+dszMIJo3sjbcN3gn3e06
	+buqOcqQUqy9SGzruxxu3F0rTj+vg5znlSqWBtKdlBWb/Ddq4T6O51MicFisfbfz7ftpDpXP0M1
	0zH5Vzs18c8g41flWsAfRQbMr4VLurKzW3cOYA8io/l7q++L2NMk0Nj10fhom7euQ32ItLBhalT
	15x24vYOU6gRvEKuR8M8bMuSGO1WBGXcKVP9nDLyCSlRJoM5sB5hYzGnHkx4PPVuBczSY9sSQSj
	/vyOBqchtEwV2w6XS6ZtEiqaMN31tdwCCZNCH+nr6UZZzhkVHQNUwLB/Nxkb3kblMUFVzLIwMUg
	Mq0vazAG/JMpZAEO9QCmnH3oi+mImCxUPtwJmTY9ebTLvfqL/lFh04ryAKcTvHh87lkfgt3Qu7r
	hFcP3AVnmOPLgxAV+BMttjT3QjCIMNzUbWvdFOI/k7mB6tlyPYtBu99YdVUWZdlMJ3zdBHV8sVI
	piJRy4PYYB0PtzArykQpE4KDnKpqBQ2UAaLB1mLqTQtjie1HuGbPgMw6Z1njl8xd6SMWe8jpRca
	yCvrS/1Vx69FGIUXxJYxb6vEE4dUIuhamUxHx+3YJndlDhdjwXnEf5k=
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr349777555e9.8.1798471603292;
        Mon, 28 Dec 2026 07:26:43 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm522667335e9.5.2026.12.28.07.26.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 07:26:42 -0800 (PST)
Message-ID: <5eec4f5c-1d75-4e3a-b7c1-933217f717b2@blackwall.org>
Date: Mon, 28 Dec 2026 17:26:41 +0200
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
Subject: Re: [PATCH net] net: bridge: switchdev: continue MDB deletion replay
 on error
To: admin@wizle.tech, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
Cc: bridge@lists.linux.dev, Vladimir Oltean <olteanv@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>,
 =?UTF-8?Q?Jens_Emil_Schulz_=C3=98stergaard?=
 <jensemil.schulzostergaard@microchip.com>
References: <20261227-mdb-del-replay-v1-1-b24a991553da@wizle.tech>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261227-mdb-del-replay-v1-1-b24a991553da@wizle.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 12:10, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> When a port stops offloading the bridge, br_switchdev_mdb_replay() replays
> the deletion of its port groups and of the host joins to its driver. The
> replay stops at the first deletion that fails, and delivers none if it
> runs out of memory while it collects them. The port leaves all the same,
> as nbp_switchdev_unsync_objs() has no use for the error, so the driver
> keeps every entry after the failed one, and nobody deletes them later. On
> DSA these also hold references on the entries of the CPU port and of the
> DSA links, which then outlive the last member of the group.
> 
> Stopping makes sense for additions, where the error fails the offload.
> There is nothing to refuse in a deletion, so go on past the ones that
> fail, deliver what was collected before an allocation failed, and return
> the first error at the end.
> 
> Fixes: 7e8c18586daf ("net: bridge: allow the switchdev replay functions to be called for deletion")
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
> This was a part of patch 2 of the mdb-pair series [1]. The other part,
> the replay with multicast snooping disabled, is dropped: Nikolay
> Aleksandrov pointed out that it breaks lan966x and mlxsw.
> 
> [1] https://lore.kernel.org/netdev/20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech/
> ---
>  net/bridge/br_switchdev.c | 33 +++++++++++++++++++--------------
>  1 file changed, 19 insertions(+), 14 deletions(-)
> 
> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 10f3aea6a..dafde15d3 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c
> @@ -703,7 +703,7 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>  	struct net_bridge *br;
>  	unsigned long action;
>  	LIST_HEAD(mdb_list);
> -	int err = 0;
> +	int err = 0, ret;
>  
>  	ASSERT_RTNL();
>  
> @@ -740,10 +740,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>  			err = br_switchdev_mdb_queue_one(&mdb_list, dev, action,
>  							 SWITCHDEV_OBJ_ID_HOST_MDB,
>  							 mp, br_dev);
> -			if (err) {
> -				spin_unlock_bh(&br->multicast_lock);
> -				goto out_free_mdb;
> -			}
> +			if (err)
> +				goto out_unlock;
>  		}
>  
>  		for (pp = &mp->ports; (p = mlock_dereference(*pp, br)) != NULL;
> @@ -754,23 +752,30 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>  			err = br_switchdev_mdb_queue_one(&mdb_list, dev, action,
>  							 SWITCHDEV_OBJ_ID_PORT_MDB,
>  							 mp, dev);
> -			if (err) {
> -				spin_unlock_bh(&br->multicast_lock);
> -				goto out_free_mdb;
> -			}
> +			if (err)
> +				goto out_unlock;
>  		}
>  	}
>  
> +out_unlock:
>  	spin_unlock_bh(&br->multicast_lock);
>  
> +	/* A failed addition fails the replay. A deletion cannot be refused and
> +	 * is not retried, so deliver as many of them as possible.
> +	 */
> +	if (err && adding)
> +		goto out_free_mdb;
> +
>  	list_for_each_entry(obj, &mdb_list, list) {
> -		err = br_switchdev_mdb_replay_one(nb, dev,
> +		ret = br_switchdev_mdb_replay_one(nb, dev,
>  						  SWITCHDEV_OBJ_PORT_MDB(obj),
>  						  action, ctx, extack);
> -		if (err == -EOPNOTSUPP)
> -			err = 0;
> -		if (err)
> -			goto out_free_mdb;
> +		if (!ret || ret == -EOPNOTSUPP)
> +			continue;
> +		if (!err)
> +			err = ret;
> +		if (adding)
> +			break;
>  	}
>  
>  out_free_mdb:
> 
> ---
> base-commit: 9b5851b2827ebc361426082874a1d274aa989799
> change-id: 20261227-mdb-del-replay-15b8ccfa2621
> 
> Best regards,
> --  
> Anatoliy Oleinikov <admin@wizle.tech>

This looks good. Since nbp_switchdev_unsync_objs ignores the mdb
replay ret value, can we drop ret and use err throughout? Keep the
early exits for add and clear err after the replay loop. Del will still
attempt every queued entry, including those collected before an
allocation failure.

Something like the following (against your change, completely untested):

diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -703,7 +703,7 @@
 	struct net_bridge *br;
 	unsigned long action;
 	LIST_HEAD(mdb_list);
-	int err = 0, ret;
+	int err = 0;
 
 	ASSERT_RTNL();
 
@@ -760,23 +760,17 @@
 out_unlock:
 	spin_unlock_bh(&br->multicast_lock);
 
-	/* A failed addition fails the replay. A deletion cannot be refused and
-	 * is not retried, so deliver as many of them as possible.
-	 */
-	if (err && adding)
+	if (adding && err)
 		goto out_free_mdb;
 
 	list_for_each_entry(obj, &mdb_list, list) {
-		ret = br_switchdev_mdb_replay_one(nb, dev,
+		err = br_switchdev_mdb_replay_one(nb, dev,
 						  SWITCHDEV_OBJ_PORT_MDB(obj),
 						  action, ctx, extack);
-		if (!ret || ret == -EOPNOTSUPP)
-			continue;
-		if (!err)
-			err = ret;
-		if (adding)
-			break;
-	}
+		if (adding && err && err != -EOPNOTSUPP)
+			goto out_free_mdb;
+	}
+	err = 0;
 
 out_free_mdb:
 	list_for_each_entry_safe(obj, tmp, &mdb_list, list) {

