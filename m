Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538967;
	b=m2uIuESj3kIMogrudIJi3aWUINpTM2Dz8G+CPos16oy5aw0uvWF+CTVPlJfUbJGgZwsa
	 cSZLY5ZtrqWLzDBmiF3tIlx7tH5fFUAs3aXD8rIKmpZFfd1a3K4MrBG6L5cWodKYaPCUC
	 2SSOkeghlolYK3cGwWXB33YlYcOBplOy6QxNpwFZuSfLrgIZOsXbclerA2h6MYQccsReJ
	 RByFTa6eCSJd+9clxC8jF13gATfBeR0osnxhVk5850FvCjJpSn9DhQR5+zHaRN48eWy0j
	 qD54bFQij3xZF9BIjZa8QAQo+YPiGzGRiA3fTbPT2BdiPwUjbh2xWyGYssgoH+5LG+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cz/gTPKLmpo5d9Hq7WPI15gcmWzs9s8jKyIa+DVsjj0=;
	b=tRJDTEAQ5MNnWA8nYyPucWlyQR+WNuyyPpp1AxJsBjN7SHQtY2OI0N31wiE7mVqGhAc1
	 +Btd76vhrNBH49CGuQdgwG/UTZzpqonBj6owBY84FBdkSIS4kIN72zHH9pZ+BrwO7LnFW
	 Vra+VecnjIbaOOr4qHvNgD7JixIq38OdHzCdzjTg/flyKnri43uIXQd+CPQeGlDZF878V
	 Xo9o0g1+3xiIHBakOa0u07Epm+EKbq9DqMoxq6K8PcBG9/TN8fCumQy7u7Tx0LXBFlweQ
	 BbRVb3YmWrVIta0lyaasxtbWhD9SDQxKgHT4KlyhdxKDOp/xA3UIKkmNGE8eLKOdmCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3Ey1Yxe;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4058D606A330
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4058D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3Ey1Yxe
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f47a869962so24182555ad.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 02:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538966; x=1799143766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cz/gTPKLmpo5d9Hq7WPI15gcmWzs9s8jKyIa+DVsjj0=;
        b=l3Ey1YxeWGW4TBrGiPqtogGAyLZU5rJVgHFodmC/FHP9sYoclATfW7Ea3l87fkHS5u
         Wi1sXlzsK72Wa7bfw4OvD0eXS11PSAc03bdkEj4zX3JRNRN+vHt9ttbSDWHRzhtpuVBs
         Ab0npn1c4/Ahas4xucgRn5XbuADpU+fEwkyuX6H6xoz8D3FJw5T1BZ2qwQCH7Ezm0hxs
         vt5cXD3bm8Odpm5A6t6sDzA1Hsxmf9oTs5IboRrlKBSp8Stvc1RY05n26nCrBRhEg41U
         h+DamMoVFI2co5Q3J0CIHvPGKIiKAly3v1AoRDFMAvnOFnv++ycWIFeYOXjvcI+XcISb
         Llxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538966; x=1799143766;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cz/gTPKLmpo5d9Hq7WPI15gcmWzs9s8jKyIa+DVsjj0=;
        b=B8J1WA7jahGryPFP5n7Xew/utA7SGAvnVvxroio3hiEC9FVmD8DICLfqyaGwLGXPKs
         AYCHTcesl9zPqOIfqIyFLfkCghpr5BMhn7qHZjrrIUoZOF/x3y0h+dw8Zisutjm6Opmh
         KunOENSQPa8n/4ghRCV1h4Tfv8KCK0JGZfHKgP5oq6pBE5ujUgHlj6ySKitSLM1cfuYR
         9mbm3l1OcQapHkZpoQzBqRcBq6DSr3eq/oN7RHbK4Tyzz/Ml78w6duWrlv0wR00qWCYg
         n0CmqLfRiQvFqJvtgSl7i56URQGyLXaB7E+HdbwuZzSj9oR9h7qu+ndS7YvhDQkNi0hC
         hVgg==
X-Gm-Message-State: AB4q+uHhyLYhWe27Ic26shFaWEjaZaijS88emPQV3HqQvwRAV+R7HUQv
	PIW8YcQKlrlal/M/En3bakUWU3kJJQGF0G7FvffI160zwjA7B/onZ0CS
X-Gm-Gg: AZFdTZchVaCkZ/3Uum/fq/YbC+93i3dNfPu57BknXSiTycoz+qcCgkGv3qYL8d625oN
	H280eQ3yPXizYaxtGky5Y87QOwNXroXbaqeZxfJN8uKKafPxOAXdod3n2L7Xov/6rhcoy7gB0yx
	h3ahmtrzrhX8aRfdovCEWMKFC7NkJiihVgndxRJ0WF4ZyH2t0XaRv6dFHFESJlDkdZ5cFFcfGPQ
	wgXzIyfI95+e84YJyd6EBl//bKpcUt9YHQV5qMvOd/tsaOia3nNasAYAqbBAbXTyUYfEXh53ErA
	FQ9yF9kkqojXqmno1E0wxNBL27lYCULooA/q/dmdcaeeqLYEdSTJvovATzavQCH/S15WhXV7LgN
	vdmc/DegHhEHcRGSA51VMlAiaPDjxUJqTxRbjG9tRNBxQH+duvfPPyI6M7CacxkRs6BKpIKlLwL
	Io9D/SaaKUxTqjJsrpFWtTt9fCQPKwFIzKsncnSawnPbwHk8zw46qwl/+jSPLGhj77XJoFoFR+K
	RTqMBWdKgrgdX4xLgt7scWZ9zGnX4aqBt5yRB4UEhbHJwCt53HyYhf+WiiQqx/p9GHk6vj7d0Fx
	1AbiosTCnAARDjcuruW3KvA9XpRAyZyptqMdWEawWdjLNgfxFkyXRvrD1IYtg/3n
X-Received: by 2002:a17:903:181:b0:2f7:1d6e:aa5 with SMTP id d9443c01a7336-2f77236fc2dmr191815945ad.50.1798538966392;
        Tue, 29 Dec 2026 02:09:26 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm203534605ad.67.2026.12.29.02.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:09:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: bcm203x: poison URB before cancelling work on disconnect
Date: Tue, 29 Dec 2026 18:09:19 +0800
Message-ID: <20261229100919.2935302-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

bcm203x_work() submits data->urb, and bcm203x_complete() schedules
data->work in the BCM203X_LOAD_MINIDRV state without checking
data->shutdown.

bcm203x_disconnect() calls cancel_work_sync(&data->work) before
usb_kill_urb(data->urb).  If data->urb is already in flight when
disconnect runs, cancel_work_sync() returns immediately while the URB
completion callback can still run and re-schedule data->work before
usb_kill_urb() finishes.  Once bcm203x_disconnect() returns, devres
frees data while data->work is still queued, leading to a use-after-free
when the workqueue runs.

Simply swapping usb_kill_urb() and cancel_work_sync() is not sufficient
because an in-flight bcm203x_work() that already checked data->shutdown
could still submit data->urb after usb_kill_urb() returns.

Poison data->urb with usb_poison_urb() before calling
cancel_work_sync(&data->work) so any concurrent resubmission fails with
-EPERM and no completion callback can re-queue data->work afterward.

Fixes: fc501ad7a10a ("Bluetooth: bcm203x: Fix race condition on disconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Found by code review; compile-tested with W=1 (not tested on physical bcm203x hardware).

 drivers/bluetooth/bcm203x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/bluetooth/bcm203x.c b/drivers/bluetooth/bcm203x.c
index 23790ee..ed3b1bd 100644
--- a/drivers/bluetooth/bcm203x.c
+++ b/drivers/bluetooth/bcm203x.c
@@ -237,10 +237,9 @@ static void bcm203x_disconnect(struct usb_interface *intf)
 	BT_DBG("intf %p", intf);
 
 	atomic_inc(&data->shutdown);
+	usb_poison_urb(data->urb);
 	cancel_work_sync(&data->work);
 
-	usb_kill_urb(data->urb);
-
 	usb_set_intfdata(intf, NULL);
 
 	usb_free_urb(data->urb);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

