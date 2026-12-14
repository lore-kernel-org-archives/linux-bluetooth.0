Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269612;
	b=4dwtDMHLgzlDG5Ajx5eoxajIarw8t2M5w6qkwxcpB2qd29Tf+quNH+QupjEyB5CpI6lo
	 1MFxtOKGG5KTjmnQoivQc6bIRulpPF8vz2Da3Bqae0YZrlhuj1s/45Fp7ayPNcoN/oQ4Y
	 vfQjOomN1ILeAgqrnzdfcPPXE9CeNyMD97HWfoUzJ+5QWMc1S9O8EjQUKikrdZcPp8k55
	 LBmNxRQvhExLt21SA2p2LWY9+9y6HJIRkIiUFXUqy4rGaZxatrhc66bUBKMWyJ1NEZBWu
	 ammFPrBz8df60qQGQfgS9kcgJwkoIrOubgvOtr22+VbBXhQbD+MVJTfpbU5oI61Ce1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
	b=VEB7IBzP8COabOhVeY39NHQyryglC1AntKMCQUc0kCP31GHR9feejSh7BEETIyGBFPbi
	 R/oEYS1JJxrubAZkg9shMuynlAWiow8mm8ibn97zVWaRc+wXTEy9fq6ETZ4Vir3CZhq7i
	 hHDcqoF7uHOujSUkiR/iiZJL0pHboIGOtLNvS+mNBCsDjqX/K3ItzTLDBKA6jzhNQVsUm
	 h1AuYJ+5LS80zKjXhlaDpWvGA1p7nR/f0fECycEtP4mZ+zweNraGuBsw9Fw4tMXnEqj6b
	 I+tUnmNzsa0yFAyK8SZA9LIt0eHujGCoaCzNWe6ddvw7cxuUF2TzQODUlSKdD+Ukhpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcUmGDwd;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B6D606A68B
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B6D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcUmGDwd
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f0389a4086so2095229e0c.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269611; x=1797874411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
        b=BcUmGDwdec+23HFtF65nUXQkpKoTNMnq5dlUMH71Rj3zdQ+1n2n0apL2fNdCQtH9tx
         S3ws2Hr70iBJ+oicWrRvXPu3+KZIWGzii7xQXFunUHUaydDn3oYnNufnPd9cYXfOgze6
         8bEhNPbIugxvC93vPZs4Woq9p6UkPhFmw1hTCwHvPy2Ve8L0mnOW9Q9egTN7fyo9EeX4
         8kxzQzByGZSq3joVCJC0OsV4/jZaBdINe+7uYIZSu/g0t4ZClFXPcXRVPaiqt9J1mVSi
         0EGHWCNRHL5+cU2CNNsjngL5qDr8prOzJ6SugwrgybZfyn3qAQpJOT2kyUjdlkOvLUrK
         Ytjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269611; x=1797874411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
        b=Ww0vxFSlLI/BWRnx4LKM5ElQEyUhF47lvDJlZHnrlYlb+D3v1i9/pkN45r1ljqm73z
         COfwubRpFksdWROUHEmxVEYxFP1u+zNL+YGf8JDRM5km6kvS51vzT5fiY0xmyMgKP/aG
         o+39ruiAK/ACVdwL1T4bCQTv7fz93VFJzEf4D5tBS9vF7n5v6GPvN9DUf5wFS+naBlm0
         0fiWyVYpOyXImVRsceePPY/6zG74uZCJ0p2LcIDBU3lCi5ymuSY+1Nq4+Jdxasmmkni6
         0shfLmEj5dNTHKSXl0SNmahylFQCRwXBNY+My47Heg0L74kvKGZgStV1NwBEPohJQlmJ
         dk/Q==
X-Gm-Message-State: AB4q+uHJ03nwxvNnJ8TxqXwT/eLWuagt9icB26AC7Avpo8nuJoyW8Zem
	RVCBC7pKMXZpoLp8MyUu1GHi0oRXT+jjVgOgic8yCzlgv6j9y2OB6m7Eh773drMz
X-Gm-Gg: AZFdTZcrSCBhboj1XQW8DqaBXyV6fBb3exq6hgJ8lBXVBzt0Z/eYPh/GogUZU++6d/8
	xBHVstUA3NQmkwHqDn77W88tZzwuz9Q5zA5jU58qGhSEPvUt6Yu0D1itGB04rdHDbA2cybRzFJa
	cOh1HBDC43uKPa2oLU94oeFsvZKVNnWJZOfFW8NBBOIIDeZAzDB+vQb9UeH2CROjhyqJ5Hm8rUM
	AALknkZmrrQIBRips0nzKCDP77laEpidwgWUzvhmRMzmxjzsqP8BCedWjbFy4c4VnLUgYEImRcI
	TVUkjiYmdi1thouu9hzE9qt6vHbVCqVBbpBknlDUPMc7N5w0qNGjaHOBN7+5M5od0UTxeDXQEb4
	EF8ewdbn5E1jMVCmhnlyq5vKmS67jtE+bilVKHq4tAIXXC3rwFj656qCwyYN1goTvXMdaXkuCB3
	aAdPOcHBjHQdVAGatHooJrJNNSiM3rmZASfURlnMWJALfBiHRegWzDrkO7umt0T/chCnX7YZnzT
	tDO3Qf9uMRW1WVc8yU/fDxn9CTUdm7x23ok8Jk3sIv5zVGPfar2F/LwnNRh70tOQcVqf1mFapIt
	oafLCV9+3S/RxnwMjEn7lR36lHm9PavHSYcuyUktK614ZhHh9ZJiReizIbp5nK+EN463DVpMtt1
	UflZhMm6TVw4klRmfOjkc0lyJC1Lh/kDgFdFs8g01unoXCdAIm/vD/KU=
X-Received: by 2002:a05:6122:4f9c:b0:5eb:7686:48f5 with SMTP id 71dfb90a1353d-5f17eaa31f7mr4370613e0c.8.1797269610927;
        Mon, 14 Dec 2026 09:33:30 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.30
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:30 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 31/39] doc/functional-a2dp: Document A2DP and HoG restart test case
Date: Mon, 14 Dec 2026 12:32:46 -0500
Message-ID: <20261214173255.1070867-32-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

