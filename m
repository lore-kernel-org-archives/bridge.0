Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549085;
	b=hzfvtrWdLGKZa+bjS8Ntic7C6yS7rQrk7QizCE7Vni2b75+BRSR1WwUdHCAlCrfQbQs1
	 /c0e9ZY+llEDqRd3lgmnDqP1hYorsB4CcQdDjdkyE8uHkw5jZb75FYhPuzjOKJugjsA+6
	 YLPA5QogFFJYLi0NJyVFLIwBNV73hbh7NDYNgERnQM7JX448UF/dFMdHKRjZM0GpOcBiX
	 j/GpsvrHZulwJ1Wcmp4rFGilWj0drF7Rpjy+Hyi57pBHYoyoN6UiBZWjojhjoLqr33UQW
	 V5fW4amPXqM14Bk59UHIxlPRc9xBEnPQcaVpcFfLX6TYFEyuIHYo5BneJGbjfe5THIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EKZgbaEHPBvmUyXpSyH6gmu7A1GIq3iymTAU3arlN0c=;
	b=v1HFQxdGu33XUqbmA374DdU1I5cGKSieZJw4sYFGevOM+O7NLRKOe50MVO5S8QIb2t6o
	 fhP8Mp5w9rl9YgH7+Z/KY6iaWOZXCb8mXymqtQa8HdIKzlXsZFMMNW/AsSKu8I1yKb3fJ
	 XawkBrx1CTSCGqk5wA7bfhRTmWxJACVHKiskQHEMjvd2ltZSkmAyMsHQSrNY2qG0w1qNK
	 WSY7znE7Vvzl9l0IzlzV4KAF8eUmrhJmvcBfcmqYsdzE7/0qpo7vljGPGSXYaipsmwoIT
	 QHneh4uR7qKowdUPkZiflSpOpNQ08udzj9ait7ns9ReiCNYcJxTtB/GINWjWHadlczw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="F/4K5z5u";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA0C606A330
	for <bridge@lists.linux.dev>; Sun,  6 Dec 2026 09:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA0C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=F/4K5z5u
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so338686666b.2
        for <bridge@lists.linux.dev>; Sun, 06 Dec 2026 01:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549082; x=1797153882; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EKZgbaEHPBvmUyXpSyH6gmu7A1GIq3iymTAU3arlN0c=;
        b=F/4K5z5uuYFD/6lowEY/f1T3mlYATxX4sLiQXdXavhvAk8Z3bVBWTQuzuLJ7aZamXu
         1IoHXXYF39DIa/ojGH8Njgj1pL6AJcCoespoJrgTp1Qs+gt7l8jpU66fEeBw9sCzVgl2
         7qpMKHACpjr9W0qSGH2Nuq1G61hGMPExrlw59JyAoLzjhBcnVpRH0fO/7NubV3CwJ1eB
         LNoqx2wmjgXfDEPeAHTwPfudbQrpj+IWO23f1T8MbfmL69JvaFF5r+Hqi27fW+GCkAPu
         Z2rvcaozGsvp9ZxFolz+A2oM77dQOJYlj/CQZHWdyh998dCvhz1Zf/s5HHDKrT6nvBT0
         DgTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549082; x=1797153882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EKZgbaEHPBvmUyXpSyH6gmu7A1GIq3iymTAU3arlN0c=;
        b=GeHrM/2tWb8HpTlxV8R8I4+IgahN2Ee/f/LkmsQcTnBsE8j6QMNBXOxivFJHTsVOYt
         hFK2FfFB04EdMdr+PMpwKrmRMVlYMHA+Xo84heTQ8EaAwwSfiZq5CPQlult2AW96+x3C
         hkFNLv2n3HLTYC6CuxzJZjBXYOLHJ1rhbjIfBHx6ZO7d6VlfUFng7FgVMNSqDIrLOcUW
         Z3cVgKZsEHD6wHHyVVKBz9CW29Kmt7XVSXHVOx4NrcFzkVWyts3xcjvjdCCkumY+UHYX
         Xdw6ZxLD/bu7RcwkRMkmsPNwfje9/hMcOboDLwMv0Gbpp/eFGzFVyWzFoMZp8sRyfqTn
         hjqQ==
X-Forwarded-Encrypted: i=1; AL+hErFRQI8PzM+FPxEtfZsLPAF9CAfKCP6hsQ4sRlwknw2KEOXUNYaUPG+dlXMlxLdIOZIdniESzMQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Av3VDqeTBw7+58XqOU3qYk9daWptEgq4VnmpdtjhEB4+WKl/R
	UTVgZ+UVlieT8x8ZPwUQjZ1sMXmqey2BYVHsFXGYm1IVCQIkcata8KIUxSKI14NSIQ==
X-Gm-Gg: AZFdTZezb150cicRb6ow22mAt51hIJelZsK+TJ8PIvPAukD+CEZhJR71DaFzpzhgOl8
	lAAKWcc3rtKzR9Qg0ccmMPTeF2IxHI3wREV+q+4uP0v/ok/IOMzdtkW0LHerKZGtkVevjbt+/zh
	/D7ilS4j2kJ9h3o8KMSh3CjdNPO7NlJCxW0l2gbJVIhlEm/ZbCC6DNAKpXBDXbmhPEgwEDKn09q
	hAexmKSz7CSdqQi2up4mOYWmySd+yqAL6BjRSN8b8cRIHRoS4RUj0ku4uud1/WdwpA6RJvHuHeW
	TNL3DmMThA7gIivv951ZHjQE4PHNQ1cIMdMw6F51WtmEFisJG5qM5v+EXQeXSG8jKePjblqaYNs
	RF2T45x3E5nOLv/yu1ye9rTS6DEDBlGHhtyp5H7WXmg3S7XIoYvwORfe+FLfWysdZmVwFU25rkz
	37QW5IUoCzHkT5b3zI0GdIXRzAg8p5+D6vn02MIzGlWl830YOtqrwhnJEeJz+CZFKqpJvUFwibJ
	Cf+eAIz0Hch3eZqf0s2k5VQ8gz8P3y4o2m5Wnim3mlbAM/JB12U7/7nhffQiE/5F47w71LvKDre
	zJXxujAimY01Jn3nZae5pvm8WaMPA37QM2+drEnW38ZsfBfvtlOve/iYBn0OGI6Qooyw8VZZa1X
	e0W6Yw/XsasYms+QE2V34PBbf4eTBbnNObD0MGmfFaf+45PZ8Nud6U+5negQhPDoamcTzbjCfAF
	UpFMY2YNsLEm+DRGsiEdAGa7g+Ypv+5EubqFJa2kPIXODnYl09yUzfFtIlv1F8XI2bdtTForXNF
	Iyb0xMMSrvYLtOA5GVGK+F4RggbZXcTUC0WAMWtGveSFIW/q7+bOHRieEpxco4doBOj2TPI03m2
	Leb1plf/cKsMUtiW5JDN3lK2hDWpjr46C1F0gS6JRZE=
X-Received: by 2002:a17:907:ea5:b0:c31:7495:e57 with SMTP id a640c23a62f3a-c526252d478mr465483566b.44.1796549082187;
        Sun, 06 Dec 2026 01:24:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5546d69674sm75055666b.26.2026.12.06.01.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:24:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net v4 2/3] net: dsa: hold the device a queued FDB event is reported to
Date: Sun,  6 Dec 2026 10:24:37 +0100
Message-ID: <20261206092438.95580-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206092438.95580-1-julius@bairaktaris.de>
References: <20261206092438.95580-1-julius@bairaktaris.de>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dsa_user_fdb_event() queues an FDB event on the DSA workqueue together
with the device the event was emitted for (orig_dev), and
dsa_user_switchdev_event_work() reports an added entry to that device
with SWITCHDEV_FDB_OFFLOADED once the switch is programmed. No
reference is held on orig_dev. It is a DSA user port only when the
entry is on one: for an entry on another port of the bridge, which DSA
installs as a host address, it is that port. DSA flushes its workqueue
before one of its own ports leaves the bridge, but nothing waits for
the queue when a foreign bridge port is unregistered, and a work that
runs after the device was freed reads it in br_switchdev_event():

  BUG: KASAN: slab-use-after-free in br_switchdev_event+0x41b/0x550
  Read of size 8 at addr ffff888004d00000 by task kworker/u16:0/13
  Workqueue: dsa_ordered dsa_user_switchdev_event_work
  Call Trace:
   br_switchdev_event+0x41b/0x550
   notifier_call_chain+0x9a/0x2a0
   atomic_notifier_call_chain+0x5a/0x110
   dsa_user_switchdev_event_work+0x32c/0x4c0
   process_one_work+0x8e1/0x1640
  Freed by task 139:
   kfree+0x1b7/0x550
   device_release+0xca/0x250

Hold a reference on orig_dev while an added entry is queued, as mlxsw,
prestera, sparx5 and cpsw do for the device of their deferred FDB
events. Unregistering the device then waits for the work, which does
not take RTNL. A deleted entry is not reported to orig_dev, so its
event neither stores nor holds the device, and unregistering a bridge
port does not wait for the deletions of its own entries.

DSA held the device until commit 425d19cedef8 ("net: dsa: stop calling
dev_hold in dsa_slave_fdb_event"), when the report still went to the
DSA user port.

Fixes: 93c798230af5 ("net: dsa: call SWITCHDEV_FDB_OFFLOADED for the orig_dev")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found by an LLM review (Claude) of a DSA FDB change of mine. In QEMU
with KASAN, with dsa_loop given FDB operations, assisted learning on
the CPU port and a 500 ms delay in its FDB add (test-only changes),
deleting a veth bridge port right after an address was learned on it
gives the report above in 3 of 3 boots, and nothing with this change
in 3 of 3 boots.

v4:
- Store and hold orig_dev only for an added entry, the only one the
  work reports to it. A held deleted entry made unregistering a foreign
  bridge port wait for every FDB event queued ahead of it (hosted
  Sashiko review of v3, Medium). In QEMU, deleting such a port behind
  five queued 400 ms FDB additions took 4.15 to 4.18 s with v3 and 0.05
  to 0.10 s with v4 (0.04 to 0.18 s on net), in 3 boots each; the
  use-after-free reproduction stays clean.
v3:
- No change; rebased on net e9d78fc6741a.
v2:
- Rebased on patch 1, which changes the same exit of
  dsa_user_switchdev_event_work(): its out: label is above the
  netdev_put() added here, so an event it drops still releases the
  device. NIPA could not apply v1 after patch 1.
- The message says how the bug was found.
v3: https://lore.kernel.org/all/20261204222045.214014-3-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128133503.3887987-3-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261122173347.791590-1-julius@bairaktaris.de/

 net/dsa/user.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/dsa/user.c b/net/dsa/user.c
index 81f0d3901209f..8b7e56416017c 100644
--- a/net/dsa/user.c
+++ b/net/dsa/user.c
@@ -35,6 +35,7 @@
 struct dsa_switchdev_event_work {
 	struct net_device *dev;
 	struct net_device *orig_dev;
+	netdevice_tracker orig_dev_tracker;
 	struct work_struct work;
 	unsigned long event;
 	/* Specific for SWITCHDEV_FDB_ADD_TO_DEVICE and
@@ -3697,6 +3698,7 @@ static void dsa_user_switchdev_event_work(struct work_struct *work)
 	}
 
 out:
+	netdev_put(switchdev_work->orig_dev, &switchdev_work->orig_dev_tracker);
 	kfree(switchdev_work);
 }
 
@@ -3774,7 +3776,14 @@ static int dsa_user_fdb_event(struct net_device *dev,
 	INIT_WORK(&switchdev_work->work, dsa_user_switchdev_event_work);
 	switchdev_work->event = event;
 	switchdev_work->dev = dev;
-	switchdev_work->orig_dev = orig_dev;
+	/* The work reports an added entry to orig_dev, which can be a foreign
+	 * bridge port that is unregistered before the work runs
+	 */
+	if (event == SWITCHDEV_FDB_ADD_TO_DEVICE) {
+		switchdev_work->orig_dev = orig_dev;
+		netdev_hold(orig_dev, &switchdev_work->orig_dev_tracker,
+			    GFP_ATOMIC);
+	}
 
 	ether_addr_copy(switchdev_work->addr, fdb_info->addr);
 	switchdev_work->vid = fdb_info->vid;
-- 
2.53.0

