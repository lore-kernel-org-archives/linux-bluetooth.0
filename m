Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034545;
	b=5ZBPthJwLTt2//I8NM/Nb5EJfGjZ+Yl02iOD3z/yjIY9IdkteBmbMW4lDEo1H4fKKmHV
	 pCXP4ES/5dekdE6qr+RBGle2dLGqHNNbdWrtg+aGk3/S1D4sit+FJPnMoXnqmXewezK9x
	 zF1GG/QrZb4Yz6ykWoCxS+X2HCma7bIwWfHCMfCFrNOWqzQ1vua/LYCx+8ZAisHrp5bBW
	 F4azBACt9FNr88lC+HvbbPefMi/6D6qSClAktIYe/ES9L++Vi12BrgcqAyT105Grm7I8h
	 85SLdKqYIU5OreIp+hroXceonGZv0nW1TV0ZUyCU3xQxH97k943NpWANTbfe7/Zufjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=smMbT6f/ztCjIbICs30D/Ixw+iFiYeyoMGvFsKGlD4A=;
	b=I8XvON7lFT2zEg207bWxkhcQgWAwgWo08AnZ19kRJ36hKH247FYM6Ofn17Q6opBBm1mu
	 /fo/WSnA7fnS1PQfGF16GMSpb2j/ZgmKctqozfIiA4+yXIZAm4mlsOQYfxIybwBUhZMvx
	 1PSopOheesFbcs45Lcj54gyTSbCHonD5Jsoqi+HOFZTCEX6oKcN9F39roHCm5//WHZLne
	 Fo/7EFvfC6y9qZuMRfwNYUYOprYQtPX04qqkyJFr4jjgFZ8PRpajJnQH1uKzTgps13Ov+
	 ek82zpiFVGJQsyx9ou16BK412XkEuTJat0lhYv2Q44MXF9cikpjqxQAu2MVLhmBViJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1O2sEdI;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB27606A33D
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 10:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB27606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1O2sEdI
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso6001766a91.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 02:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034545; x=1796639345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=smMbT6f/ztCjIbICs30D/Ixw+iFiYeyoMGvFsKGlD4A=;
        b=J1O2sEdIrb95X2s8VX8kGA7fUvWcqU+qG4FOWoPdJwCt4ah6DsBjmzEBmKanwWIZBr
         P6VWot8baScZvCp7PmjrwTJl3BF9U8MrdzRBXtd1t+otZ4GudL2MmDBciGOWqyXs+Ntl
         BqiLLXg06x4SVrLVyh2fI/D5wNMNylkBDih9packmj4/Y8Wucj0caPIH2h96Gp417SHE
         175JFdWArFvXcIjq6UpismfouYJsWDn/pKmHIA0urWfb+ikw/IAhNuLUF0JvtkuLsDPD
         cYIQRdaHC+Zsn49eDLSOXY8b7IBHmGxc81r0z9iH2vtDgAxx21RnJ50dtJnVPL0iDQV4
         fnFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034545; x=1796639345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=smMbT6f/ztCjIbICs30D/Ixw+iFiYeyoMGvFsKGlD4A=;
        b=g+CAeSeRWiNFFuRvyV/dwIl+fWztYnnfrdrBWdkFHwjEU4HStVBRUPRa6EVOBeUWQg
         3faaUUXY1NRIaRJiNLIGfcbHtul+Ia2mCxytWxCfQqjq4XUQvEPX3bAFfzXKFPc8fTFl
         FqyXyNkwn33ZmVMgkWplFNbDMKzuWWD5f6ovZquPGAqkexyh6cJIpjh30Jxc2ERtgpBe
         q5NK0uys9++3wr9PXelU8PzrN/BjN0l+rMJMhVNz4DyjircN5HVAQM0LrvgIHCRnR47m
         pi/Ob0C3prqtuL7DDQwoi9XwlnRJyPPKzMm9cRh6tx72zZijZyKz6cp5oy+vFxQyCae7
         R97A==
X-Gm-Message-State: APuU4Z/pl7wU77wR03XQUgKmHpjOS5kDM8y9vWIxRg3rbaJ1iau3q/9Z
	4OF1zR4nMMvC46NVrfnDMiLYnYjWyeVSul8bi7eB6uug/XZ5XK3Mq+Pj
X-Gm-Gg: AZFdTZeOnSL8GntoGTppdI30N288DZFGoFfvBbeAjJjQqHmfDKZe+hitVUyXW1nnnOW
	YwIyAWrI5VyscmUqC2RU448mmmXvul6IIZDwKKBbzsyKQbTgQocdA7HAuSHYOk4qOqHpP1//v3S
	Eq/0gCHZPcaf9Jv0ziAghP+08mj/cj9tP7Y7QzhxBYBDtFQ9Jc9fUMuzrLocUQqRlIkC/cL+pj2
	8w5irKRVdBe1l2da0anLWSthTNeWjs4qqQH/N12FjQqWBI6va/rwF3ZlkA3WOKxBmP+8DX6mgpM
	9KP05TzgAfZNYKlqBM7l3v7MTggykfRkfkyilmIbc3CjNW+YekaIsB4smQEJW4fWU1xp6ZIXR5w
	OzX1UrpYTF+HLJTlzQQ03sao4hMULaLuv7+zLrtKpFEQmxCY9KGqm5bSWq9QT4v7zumc8QxsQXK
	8m2zBjOQ+47L31cMZ9tBsj5OHR70mp4BPOiJbb9RwdLs1c+k9fE+YttTuOj0yel9PUUa+HZpOSg
	uoVsqwpGwtNJJCz2fhyoifHLZSUm+42ErIKYqWF8dbMn17sGdUHzR2M+g8Ulm7Rn4UPMG5Xhf0S
	lMN+CftFbldqmv8o/qtJAKbM3PTHoLA7S6CCEoOx/ER1vwLoOZ3Akl1pqHBVfABOjB2+tJIdBfo
	1EyiBwdbmYrQxlY/HT+zzYUeirgl+u4IewagBlDi9ar/0fVsrrcFHD5p3nRA0KFzedAtJKxcLXB
	+Hc01QhoCzvUa76b6cHyonSo1QbA2RQTojc/BhBg==
X-Received: by 2002:a17:90b:554e:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b41c981a67mr22606256a91.41.1796034544691;
        Mon, 30 Nov 2026 02:29:04 -0800 (PST)
Received: from LAPTOP-3B99V33A (ec2-3-35-77-228.ap-northeast-2.compute.amazonaws.com. [3.35.77.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm54614843a91.4.2026.11.30.02.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:29:04 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: 6lowpan: publish netdev after registration in setup_netdev()
Date: Mon, 30 Nov 2026 18:28:53 +0800
Message-ID: <20261130102854.1553-2-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261130102854.1553-1-luob87709@gmail.com>
References: <20261130102854.1553-1-luob87709@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

setup_netdev() adds (*dev)->list to bt_6lowpan_devices before calling
lowpan_register_netdev(). If lowpan_register_netdev() fails after
NETDEV_REGISTER notifiers have run (for example, -ENOMEM during
addrconf_notify/snmp6_register_dev), register_netdevice() rolls back
and emits NETDEV_UNREGISTER. device_event() then removes (*dev)->list
via list_del_rcu() (poisoning prev with LIST_POISON2), after which
setup_netdev()'s error path calls list_del_rcu(&(*dev)->list) a second
time, causing a general protection fault on 0xdead000000000122.

Publishing the device before registration also exposes an unregistered
net_device on bt_6lowpan_devices to concurrent readers.

Move list_add_rcu(&(*dev)->list, &bt_6lowpan_devices) after
lowpan_register_netdev() succeeds, and simply call free_netdev(netdev)
on registration failure.

Found by static call-chain audit and reproduced under QEMU/KASAN with
hci_vhci.

Fixes: 18722c247023 ("Bluetooth: Enable 6LoWPAN support for BT LE devices")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
 net/bluetooth/6lowpan.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 68ca2f4..96cb652 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -701,22 +701,19 @@ static int setup_netdev(struct l2cap_chan *chan, struct lowpan_btle_dev **dev)
 	(*dev)->hdev = chan->conn->hcon->hdev;
 	INIT_LIST_HEAD(&(*dev)->peers);
 
-	spin_lock(&devices_lock);
 	INIT_LIST_HEAD(&(*dev)->list);
-	list_add_rcu(&(*dev)->list, &bt_6lowpan_devices);
-	spin_unlock(&devices_lock);
 
 	err = lowpan_register_netdev(netdev, LOWPAN_LLTYPE_BTLE);
 	if (err < 0) {
 		BT_INFO("register_netdev failed %d", err);
-		spin_lock(&devices_lock);
-		list_del_rcu(&(*dev)->list);
-		spin_unlock(&devices_lock);
-		synchronize_rcu();
 		free_netdev(netdev);
 		goto out;
 	}
 
+	spin_lock(&devices_lock);
+	list_add_rcu(&(*dev)->list, &bt_6lowpan_devices);
+	spin_unlock(&devices_lock);
+
 	BT_DBG("ifindex %d peer bdaddr %pMR type %d my addr %pMR type %d",
 	       netdev->ifindex, &chan->dst, chan->dst_type,
 	       &chan->src, chan->src_type);
-- 
2.51.0.windows.1

