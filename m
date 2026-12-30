Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675137;
	b=L9kvegiV7ThEyDglpf/jOO8QPtoQPxG2/11Pje6q7lMoCQWvQXq5JV7twwSmFPKLLrtM
	 gxOwK9HXq4suef9W1SzrPfH1mlCtnYap3YjpvHCWUDig63yZD91iiNCc2uM35PDOmunGr
	 0aSUV0jaOzmMcbXej26fl+sxnchma8D9kAHLiPfKt62j5Yc4P+rRN282l+QoyQKN5HdBS
	 7bbfslKrjt7cTu4xUDkQlcPGZ0Q5iAsNJLrozynSY5uObqGVvIY1iYDvxExWrOWnJ0tDE
	 P8CqwDOY5Vutbfr8knaiDGO/EKLpt8veU/FDvzA8mbsCsfuV4QDKYjvCWzeUq7s7m/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5yDH65lrUJH35Zv2mANqrr03pz+Rjcd3FPUD1qVEZII=;
	b=PCKziQwfUcxZXTz6SaNbW9Vl5Grqjg16rzQx7jxz42sQUaYYhN29T6WTeSh9nLY7C7UN
	 47RMHVGV2lsq1b/B8xlrQ61ACswrU2A8Ry8+UkYIKh1PMLhtAnzPXguuHzQaYqBxFbEzr
	 OhUXljfOrZHexHNP0SlRGUhuXtS+11t0wzoPcZAhsTLWsOHei4HDVJl1G8StS24fuuF4B
	 s1xf+y69TFlDQrXDmBG6nX9itBCSkS/wo5qQK8aqGsX8iclLllMAVhsmlCEvclJ8r1LBd
	 k2+Tjcl5ltFio7aHGBbzN25qHqiGQVjCeG0a6FppjPFoLiHBgQ0Wiw38Ctz/sJjHyiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oas9hIby;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E3F606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 23:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oas9hIby
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so52643095e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 15:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798675135; x=1799279935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5yDH65lrUJH35Zv2mANqrr03pz+Rjcd3FPUD1qVEZII=;
        b=oas9hIbyJJyGqOWmrVVM9rHzzpgp2E9G5vahBxEeVlNinX3noDLVOFtFGXeehA70CM
         ntw6wZJfVAt2QzIoxyyGlNL12tD8WKm73qUZo0iOj4/1qlcVMtVujJ4m0bY7bUUzCKdg
         47fJNOfpfUxy+8zpq4kzUVpMefwLzb7iBs0XfylnAxrKaU2kpxCmPZf/1LnUfEOfQnH8
         tG15h62a3b61NdTDDmb1AKvpcTbJd1+vEgmSCXPR+H7Tz0Jp2RhdQZgc2Z1me7pxIwLX
         mUkrDujaIeZmiweKksDwzdJZvb/2Q+cBrnxXXf2WGR7qNlcuNltCrXlp54jhOFnE2b2P
         c7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798675135; x=1799279935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5yDH65lrUJH35Zv2mANqrr03pz+Rjcd3FPUD1qVEZII=;
        b=hcY3vz25pZNnbYqVwCagZ1jrLbmcNzaEMLNXG7TFU85BHrgLPnIVbpTIWrX7HfR0uI
         CBRooGEFLItj1qsk1GL5VK+EpOp2QbDdrJyZ6q44+6VJcRDxtOHBFc7hR0T8JwyDr2UP
         nPksL2QTLx7EJeG08Ekf4S6EzJIK+ihBDbR9zZMR8NNQUQvtuCGuH7S/dz+F4cLkaFcz
         IEVzFOm00FKSX1QPU25IuaLDso/WEqdElcXoTGy2Khx/QCHCC5YNMz1TYStO/nqACX6S
         8jQCGzuNNBKT4PY4cxULSB91e/KDRZ3MYEAqX8hrOv2CghiL3B2iZeTNELFAlwxsZf+l
         LzSA==
X-Gm-Message-State: AB4q+uHJrK5tMQ7XS/Szjcn8JWfkxc9Xf+RxV1gSuuiHT19QZh9TAlxP
	6dC+jOMFckPZEG4C6WlOU4m+b4tfqvxLVR0k9p6/QmV2fiMVXw8+xAaZheK6lpUokeE=
X-Gm-Gg: AZFdTZdT+j9cRlva2ArfbNpIg8u3QD/y4+sFcQi1lwMtmTrb19zLlXGY23Z/H3xHzuD
	//k6gNH61vSDj4w06qgIKHeQoUVkt44ki6SwTKl2/+gcqEvARhVbpcn3mr92XIBAMSTeqCrgs4M
	owLGZ4lv6JdXkW1zUWnzdJLmkLm84OkLifD2b9L0GKEHbgqXjS8EFsMQ1foL4US645hmMg/WkWO
	6bvvWOEg4Cevmc+VugNt6OtBh3XrNiNmDKVhPlZSMl6RtRgOPxEQRitdrarZSwaqTPV2AFGDsfN
	2qysj4PYI3WmfL+IveEl5kHtcZqkYQRC72QwvHmwD9CvcMbwhUOUCWcY7DKt+uVIbH3CRKK2rA2
	Fn2eozaw85uD+kvDvFF+KW4IeHyEqf9xpiIaN0Gn3Wf0CFcUxfeHcI4liOuazmWMf5f9BvZ5o+2
	/wTjglGajvCyzYKO+Rr9aWcGeGUWLBKfBTaW1TgNNAuvOdiJdBctvs2QXsTILO2T+bRfCRVCT8t
	NdoFR/3l1SH6sH2ASHBFh2U0xY9QOzIVs4rD0f6EWUe04U5cRdVPXB6GYWBMLnA2JJjCDgCuNri
	XVKLMHTGVLj3VK3vWUAgejj/FbKlFheqln1QK6q7ylTc/ssSClx1RU7/wBQtxmndNOWvuCVM5rN
	QQ8a5OYpgmakCYgzjs+pmg1HISLfMkjMELOMD2GbmjYHzG4VqvNQ6lg==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr445695035e9.1.1798675134708;
        Wed, 30 Dec 2026 15:58:54 -0800 (PST)
Received: from laptop-noidea.tailb97658.ts.net ([5.253.4.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm872603555e9.3.2026.12.30.15.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:58:54 -0800 (PST)
From: Juan Gallego Soler <jgallegohijo@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Juan Gallego Soler <jgallegohijo@gmail.com>
Subject: [PATCH BlueZ v2 0/6] Use Write Long for long values in bt_gatt_client_write_value
Date: Thu, 31 Dec 2026 00:56:42 +0100
Message-ID: <20261230235648.13741-1-jgallegohijo@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221120338.89899-1-jgallegohijo@gmail.com>
References: <20261221120338.89899-1-jgallegohijo@gmail.com>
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

A Write Request carries at most ATT_MTU - 3 octets of value, so hog
fails to write longer Report values since the move to bt_gatt_client.
The setup of the Apple Pencil (1st generation) includes a 22 octet
Feature Report at an ATT_MTU of 23.

As suggested in the v1 review, bt_gatt_client_write_value now switches
to Prepare Write and Execute Write when the value does not fit in a
Write Request, so hog needs no change for it.

The Copilot review of v1 found issues in the existing long write code
of bt_gatt_client, which hog now relies on: a queued long write never
starts, and a canceled long write still completes, with the callback of
the canceled request. Patches 1 and 2 fix them. Patch 4 fixes hog
reporting success to uHID when a request fails without an ATT error
code.

v2:
- Move the MTU check to bt_gatt_client_write_value (Luiz)
- Fix starting queued long writes and canceling long writes in
  bt_gatt_client (Copilot review)
- Reply EIO for failed Get/Set Report without an ATT error code
  (Copilot review)
- Add test-gatt tests for the above

v1: https://lore.kernel.org/linux-bluetooth/20261221120338.89899-1-jgallegohijo@gmail.com/

Juan Gallego Soler (6):
  shared/gatt-client: Fix starting queued long writes
  shared/gatt-client: Fix canceling long writes
  shared/gatt-client: Use Write Long in bt_gatt_client_write_value
  shared/hog: Don't report success for failed Get/Set Report
  unit/test-gatt: Add long write robustness tests
  unit/test-hog: Add long Report value write tests

 src/shared/gatt-client.c | 109 ++++++++++++++++++++++++++--
 src/shared/hog.c         |  11 ++-
 unit/test-gatt.c         | 153 +++++++++++++++++++++++++++++++++++++++
 unit/test-hog.c          |  62 +++++++++++++++-
 4 files changed, 321 insertions(+), 14 deletions(-)

-- 
2.43.0

