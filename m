Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005898;
	b=eSpBYn91A8eXw6jOAxn/rFLhsxCyPoxUVS7uGBZSVuadcaOvpb98TetirmOYfjhV6LiJ
	 ryFIjUIAzZsolS5H5fHw1FNQxHlhY86iZUuli/T6ZphVgMat6klC0ULXr3TwNzhD2PKut
	 02KxdXawo6cdoJt2FOsMZ0Me6UaB49mF15n9u0NRzw7iNMr+yuGZFpAaHLf1gATidF+CV
	 lB3CA1A5r1+CE2J5XxmnPfvFgihtPPjbjKGKlcM2j1l6QY+q9SmczOiTybR9f4EQO+GUi
	 Ldu0rGTw27RNdmm9xTj/5baWBB7IsTNNOkdpc3lh9/tdjeMHn87of5MJ7soNFYujNHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
	b=36vW42zeAhReAm74yEQtVSaDos4sR3By3Ef75uHm0431mpD8xoco4a69v5g+Bpsdinbv
	 6xPNUpGYgq8wVvnAsMXFMjzanN6dMthWYOAoDU+5A9RnltGnv+RmPLcMnajYXu7bBKRfw
	 QBgybmEYf1L7/Ua/GHqxNZr9+4zSbhJ5sMU3i6eEr2nZ9jTqxig72WrET85+I1sMmuM6Q
	 LqCT8PAzKpqJrTZ1zp6or30BVdup/jwO+5X+dvuJjeoj99CDsBpyxFX9TxaOctyOqTel7
	 Ic+Ih3v6rc6piAdRFrkKmm3fHa3RaspxuFIpubLD08kSBderdaf7UU+fQeMZs96XFug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfJBd5l3;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FD6606A682
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21FD6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfJBd5l3
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db06eacdd2so224702137.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005897; x=1797610697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
        b=XfJBd5l3PI6F9YfovQuAHz7Lj6wxyIZ76X99XfQDs4TFuCbPL2D5UaVBi0+n9Q5bSQ
         7AilX+XgQGegUhv1bb+4VJBIDZHXHNROEf4BYKXlEbH+coUQHT19jT23FcBXhw7Jd8w8
         zp3hYPoJ2ZqFWd7HnOgOwxTKgrPWTaBPbMTmB2a03qNI5waErAH97BxvuIe8Mwm1yGhS
         esyudnwbcuCMWM4lyCCMBHFG7W/MrMq1IKzdYUtIr6qvGyGv8SIvP+o+wXY6Rvg2oyaM
         e1eIWflZLhVSn/GdDDak308+JFd3AVDYhBxSKcAEwTCfBUUmRyZySYbvIJ4MxxVE3Aqz
         wYxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005897; x=1797610697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
        b=B/6OjxMNdccSgFjVOAhCbt+JC/AvQ3dKwlLIfu4eXDvuOvfRvve6K30UM7hfsNacsZ
         oEP/pmx2uuS7I6d5vILrD/0XVyOXFHnwF2Qv/mQq6+9KvBPUnD1MNyw0Hi7SUcqq/sb0
         nMTO6G1DMBem46PRz9s4Ojjxnpl43PPNm6BuI5L9MRW1j+GeypGZCkfYGOIYOj99a2k0
         k+1PlFLPMEsFwC7ja5rjM+eQ4TvHrBPr9zJH5YtZtLrkM3DGwJZPFPCjZqTmld6E+h5B
         /4ABH0hZxfoK3VxVeTXLfO6W/qhUCQGTLIS7rovoZ8xntk04kaZzQUhgZkDbQNVRFlUH
         Yr/w==
X-Gm-Message-State: AB4q+uE+Odxfd4Z5bZ9H5jZuJ3Qgd0uN0v6QHikIJhVE9oFa0Hk+LE8R
	XFludUKapz4qs7kVtz1spmk1c26nAG0XsAACQiHgAjdSuYpVeav8Zc+kLa+iQ+Er
X-Gm-Gg: AZFdTZeZbeasNm8q/ycCDvVuVXM6XfnggCAOK4U/ba7lVxBfOipVfznX6GLDGGAd8kP
	SSWbnHh0khQ5zCtppcSsaIfPAo0pFtflM75KvOyuOkqymqTTJHsHLTcL/P8JGzCiQ7ApnygM8fr
	w0undFyV2wSfHddqmD1jEilJS5M4lzieLYVMkSARLAXTEDEwY/zUVxrEIeOacy+xtUO6neibjR9
	N7O4midiJAmOD73SNSwoSoYV2rs8wge5Sl7klCNncNsExtuU2pl1VjB5ZPQIuut09R8NL53qwjd
	P41/81UtTDcwW2DekFE1vZztt50PXUaYQLWcQdqIvZ/6D5gvJdhXCAW8UFGKGmjpezQ62Z3c96j
	72itKDBG6sh7hvy0WsVnIs0ks+s2EfzMsnXNX7GAYVZsWjOigaf6IAa7YjC9p4JHgjT8xKHevvG
	fs3hzSw7LfuGJXeFD/QlI5GYA5w+16jI+/OcpWz617ZV4RxLAqkWNCONBZm1xWHiHzdxOZVEKXH
	H0hTq+SwbTSzTNZ2NnuvOaOzBD9G2QJ0umCMf6h3jjB8NsyHixUU08H4e7nDqUpdATvYeGCY+yQ
	rgyQJ7nuzyy6EEQgG+pg62l/yEDyyzmnzIhdKKzqfREi/sKLh1vWNMwMaRQtB0Hp+DcOUZZp2iT
	6jow0TUVso+WUVJ161d5KHPnGE6E7kk8KFPMn2ZiqBaM6JEELBI7t2T83azH7bbBrm1r/lf4Xh4
	Sz
X-Received: by 2002:a05:6102:a15a:b0:7db:7fc3:251b with SMTP id ada2fe7eead31-7db7fc32fe3mr478467137.4.1797005897043;
        Fri, 11 Dec 2026 08:18:17 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.16
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:16 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 31/39] doc/functional-a2dp: Document A2DP and HoG restart test case
Date: Fri, 11 Dec 2026 11:17:35 -0500
Message-ID: <20261211161743.4125097-32-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Describe an A2DP stream and a HoG device both reconnected once
bluetoothd of the source is restarted.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-a2dp.rst | 36 +++++++++++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/doc/functional-a2dp.rst b/doc/functional-a2dp.rst
index ee56c9ce832a..20927648009a 100644
--- a/doc/functional-a2dp.rst
+++ b/doc/functional-a2dp.rst
@@ -231,9 +231,9 @@ test_a2dp_hog
 :Steps:
 	1. Pair, connect and acquire the transport, as in
 	   test_a2dp_transport_acquire.
-	2. Central: ``agent NoInputNoOutput`` and ``default-agent``, then
-	   ``scan on`` and ``pair <host2 bdaddr>`` once found, while
-	   streaming.
+	2. Central: ``agent off``, ``agent NoInputNoOutput`` and
+	   ``default-agent``, then ``scan on`` and ``pair <host2 bdaddr>``
+	   once found, while streaming.
 	3. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
 	4. host2 notifies the keyboard reports of test_hog[no-sci].
 	5. Central: ``transport.show <transport>``.
@@ -247,3 +247,33 @@ test_a2dp_hog
 
 :Notes: Checks a HID device can be discovered, paired and used over LE
 	while an A2DP stream runs over BR/EDR.
+
+test_a2dp_hog_restart
+---------------------
+
+:Setup: As for test_a2dp_hog.
+
+:Steps:
+	1. As steps 1 to 4 of test_a2dp_hog.
+	2. Restart `bluetoothd` on the central, as ``systemctl restart
+	   bluetooth`` would: stop it and start it again with the same
+	   configuration and state directory.
+	3. Central: start `bluetoothctl` again with
+	   ``client/scripts/a2dp-source-sbc.bt``, then
+	   ``connect <host1 bdaddr>`` and acquire the transport.
+	4. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``,
+	   then host2 notifies the keyboard reports.
+	5. Central: ``transport.show <transport>``.
+
+:Expected:
+	1. As for test_a2dp_hog.
+	2. ``Device <host1 bdaddr> Connected: no``, then the central
+	   connects to the HID device again on its own, as it is bonded and
+	   still advertising, and ``ServicesResolved: yes``.
+	3. ``Connection successful``, without pairing again, and the
+	   transport moves to ``State: active``.
+	4. ``Notify started``, and each report is notified to the central.
+	5. The transport is still ``State: active``.
+
+:Notes: The endpoints of `bluetoothctl` are gone with the daemon, which
+	is why it is started again to register them.
-- 
2.56.1

