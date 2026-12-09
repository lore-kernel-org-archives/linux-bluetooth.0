Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800738;
	b=CJmwX60pIFdRD92n14IR+eDTFaYFsgwsd5RWKkT24820Z8LHF2DT5ateT7AtNeuBvnwv
	 GHnHa8bhNa+cyudqdZoEf+kym9qBVrm+1NuDpok9OmMmDiTXBfzhlX/3TT+Zfi8m+t34F
	 xn0uekPPRR3udE7UzR0M1JyhgYR8huqkTkuk8NCuc4vcHpcFYdKPxHXnV4B5XH8RXER3Y
	 hSCUn181qC1v01NAUuOypwvq9jEPdRh8bXTjV38cpQbBpfKYu7Fw91rwNuBNysW7PZBKg
	 KK2c1bhlpLlvfv96sFss2GmMKG7i6x1dXAP6ejR1HAU7PmUIxgjkmBGBOeUi5dqEAgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=t5+94CRzKO3hS7XnV8rwNGEGQuXx96BBFBOqXb9177A=;
	b=QgvQgW4vaEnYJNqy+TecRLP/kleC7/5a1MTnoPC5r/5IojSK+s1oVPFxdbH+wCqg1zaz
	 Tg34vYHUOk4BJmHS64ikXqdg5ZZTxESAty+MVPQyjMVKmsXrmux911EoJiLvMf02dbBwl
	 kiPhgv8CPBv0OZI2hPa11uDYVk31kmdmwnoxN9bVFLD5n7DENacIJQ8Q2Jq5mY8H8zr+8
	 g6SxIs7OpTyu9/1L2uXfWbfvw0zi6VZzHO/+lRZBODuU45vIkcoudzo/KSgn6NN3yc7Nr
	 DX9CWLmcT2DtwUODf/dkhUkvW8LDyjP4LhJvKDU4GEj2Xf78uOnLDXKEuy10cEN7vlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+mUCvHU;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE1D606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 07:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+mUCvHU
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b6b22be970so301910b3a.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 23:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800737; x=1797405537; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t5+94CRzKO3hS7XnV8rwNGEGQuXx96BBFBOqXb9177A=;
        b=s+mUCvHUvlrwA8L7qnCI1OVWmIDCKbVTpAxNIP4QgmvN2Ev4ich5hGemzOSKd/S6yZ
         dVHbui/koffiuBz7vgC1bJQSaj2tlgZO33YfvAb2i+/G+h0nCn5fZe1INIpjvvnAkBHS
         kliIDzvvCjZi7GEWZ/Bw7GDU4RIb+QT+VmFRIjj+xq0ZVNohyCi/fdsTr3P5vltr3P/q
         HfZWuejMQQOIV1pVl2RUFQbaM9NCs93j+NT90wzrZqnDp0H3dnlegErI2uvCwRB6tLnw
         8OjCu6SrVlmFP1NVku9DSV6VUolsO71QZs2kD23NonmMlvzn8t00zajxztmyRHTUtxOh
         VOfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800737; x=1797405537;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t5+94CRzKO3hS7XnV8rwNGEGQuXx96BBFBOqXb9177A=;
        b=OMcrRA/DCT4loDm7RGCpmIEq9z2DCpjuelWmL2jhGTbfRXom/Nk2pGPJv46orWc3zO
         Ee/BG5g8b187ojEgIe7ni7zaf3l4wteMg5ruGYKb7tKqquRt5fG4lKZSx6N9HkZrt7Vo
         J9p0FqHtIP6lCUFYe5D7yxYfAztfnhPeFIoEMOhQuVXIKWj/r4D/5gIOB8P9lHIvYKya
         /nsXOjIpEGIsQHafXdOVxPCbcw5s5b6UKf+JC4tyDmBZqWGKjZxHwxBsNlSIyU1iKdLG
         tQus7aj+HJCTVaJlXFZGuaEiQ3Kp/Y7d5H/MlQY9WEXhd75qQvJZgt5LGjU3TI47CvFr
         eWHw==
X-Gm-Message-State: AB4q+uGCPFlZ0862AouauycRyR0VPc2ohF1rx7I9LAbyil8xuP7qL2yE
	Fjv6uhNezlhZP3KzAm1r8hXMNaaynKQf/Td/kwKg74idn49U/Dbo7/T/FUZD4kj7TTc=
X-Gm-Gg: AZFdTZeWy36c2xD2r0R348OcHTbvYHsH7VUwcbPW5Ml/t0B5M9p+axJPqvn8jD6tTu8
	bb0DMHx0kbFoPgAaapx2wMfhAiEbf0BmCbGIEGuID4IPsb5S1Z1qRxS3H6xwt9Z07HAMUphNfws
	5xyjXej1ejT4DBvFa723E0zO/TkOJC44t8/dd8z2W0xsWB5Jndvw/nkyxaAUe/8nrIRHZKj7Sgz
	QOzQuWk+rMfCKu0j6vdojA0od2YvZZWEXvwPVQoYWPsBs1Hbjkpe4nzV+ToRoH3VI2Ib+MMXKh/
	xlHArrNudU1/FD0t6wUXckT+G6d2cOPkxKpL/1o/Fbis410/QPCjSJfzQuxLR+zBlesk+mjij3x
	98TxTh0Sib7mmN/w8tarFa+AoEw6Ok69dnDJ31+sq3oxkJSPxPsoyyDA6CI8dhUX8FUd7cAlRsi
	y8MdZwJ+kcC8VokcK1kZkO/MCOE6D7wsPyQW+KObnTSpwBtmQmM01dN+XNuLr8lS2+XXRqpp/CS
	i/BOskQTKsqNAbJthTr4tPdbewE8PW0t7p7Vd1f3Wd4C5XPsvE4B0FGCp/r8TulY7gufOwGbZar
	Mc4Hez2TYNHWrjNgylYKwMBI9jEoCasr1gGxVYzDpj9iuE+skapi96tBhzelUYS9xM+F
X-Received: by 2002:a17:90b:3e50:b0:3b5:3606:f7a with SMTP id 98e67ed59e1d1-3b86f38bb49mr2718447a91.1.1796800737124;
        Tue, 08 Dec 2026 23:18:57 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873219314sm860952a91.4.2026.12.08.23.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:18:56 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 syzbot+0adf2aef8ca78b84c4df@syzkaller.appspotmail.com,
 syzkaller-bugs@googlegroups.com
Subject: [PATCH v2] Bluetooth: RFCOMM: release session socket outside lock
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 09 Dec 2026 15:18:52 +0800
Message-ID: <179680073266.8224.7607749741757073106@gmail.com>

rfcomm_session_del() runs with rfcomm_mutex held. Releasing the session's
L2CAP socket can drop the last HCI device reference and enter
hci_release_dev(), which waits for HCI work to drain. Meanwhile,
rfcomm_security_cfm() can block on rfcomm_mutex, completing a
lock/workqueue dependency cycle.

Remove the session from session_list and synchronously cancel its timer
while holding rfcomm_mutex, then drop the mutex around sock_release().
Reacquire it before freeing the session and dropping its module reference.
The session is unlinked and its timer is canceled before the lock is
dropped, and deletion is serialized by krfcommd, so another RFCOMM path
cannot free it during socket release.

Document the rfcomm_mutex precondition for Clang context analysis and
assert it on the close path.

Testing:
- On local x86_64 QEMU with auth_ms=180, the target lockdep warning was
  reproduced in 4/8 unpatched baseline runs and in 0/20 runs with the v1
  runtime patch. The v2 runtime change is identical; v2 adds only lock
  context annotation and assertion.
- Bluetooth CI on v1 passed BuildKernel, CheckAllWarning, CheckSparse,
  BuildKernel32, TestRunnerSetup, TestRunner_rfcomm-tester, and
  IncrementalBuild. CheckKernelLLVM failed on the unannotated lock
  precondition. The v2 annotation/assertion has not yet been rerun through
  Bluetooth CI.

Fixes: 759c185d0bbd ("Bluetooth: RFCOMM: serialize security confirmation handling")
Reported-by: syzbot+0adf2aef8ca78b84c4df@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0adf2aef8ca78b84c4df
Cc: stable@vger.kernel.org
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
---
v2:
- Add the Fixes tag for the lock-order dependency.
- Annotate the lock precondition and assert it for Clang context analysis.

 net/bluetooth/rfcomm/core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index e6af6f5f5..749f325d0 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -66,7 +66,8 @@ static struct socket *rfcomm_session_connect(bdaddr_t *src, bdaddr_t *dst,
 					     u8 sec_level, int *err);
 static struct rfcomm_session *rfcomm_session_add(struct socket *sock, int state);
 static struct rfcomm_session *rfcomm_session_get(bdaddr_t *src, bdaddr_t *dst);
-static struct rfcomm_session *rfcomm_session_del(struct rfcomm_session *s);
+static struct rfcomm_session *rfcomm_session_del(struct rfcomm_session *s)
+	__must_hold(&rfcomm_mutex);
 
 /* ---- RFCOMM frame parsing macros ---- */
 #define __get_dlci(b)     ((b & 0xfc) >> 2)
@@ -779,7 +780,9 @@ static struct rfcomm_session *rfcomm_session_del(struct rfcomm_session *s)
 	list_del(&s->list);
 
 	rfcomm_session_clear_timer(s);
+	rfcomm_unlock();
 	sock_release(s->sock);
+	rfcomm_lock();
 	kfree(s);
 
 	if (state != BT_LISTEN)
@@ -818,6 +821,7 @@ static struct rfcomm_session *rfcomm_session_close(struct rfcomm_session *s,
 	}
 
 	rfcomm_session_clear_timer(s);
+	lockdep_assert_held(&rfcomm_mutex);
 	return rfcomm_session_del(s);
 }
 
