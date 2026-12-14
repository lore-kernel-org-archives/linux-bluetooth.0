Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269598;
	b=WPkn9sbmW6ZWzjxu9/BgGAhcEncQ+ytdHLlGpRNrsGCP9d47k6t1zDyd5eAzBDozTycG
	 +VMgKYnxbU6HYsXn+4m70u2+uZhndwdSvvIoOBCox5NJs44eY3mXf8B0tIos+3IQs9eDP
	 L57RmezhSoUpHUqXs3onzQkmnbhfY3TMtSI3eRmjE8Rl9y2T/MEfW3QEo05iKJlggUz27
	 Vn1PhyF6CXCZ33kQr0lhlpJfQuQ1WKzSfbLPZrZ9SLyItWyLrsRcHX/Dhk8nyfmMrOTS6
	 xvdbnrSVOwVo9AaZXNr6poyXeeNEYrm7S1r9wDoBcLgWfSd212C6JMoPtHoswqLJEuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
	b=IOi6gbyz/VPwQbwPY6kLzE1pynb4STmSsVWLGrR9m44KT+JOyHGTt40lS97ZecBjJeDN
	 poCiLNp8cwex3CR6KRxCgzd01yp6WJM76TfTSm3T+hLzNKkFI8fsHNz1Fp1QQfZuFo24J
	 RC5QczMQCY/hzWBAYOzuNis61Wrjs1u0NM24AhyvDUHxXdyCF3Ip6BjyMpvmAMnKc4XEa
	 4kfcSu37st2MNN+Ft7VyVwB1TwED5jF1tfW+KRaj+uh16NJ6fnxtG+c7C6hSrpHRaAMbc
	 IxvSi/VTDWbb0NEP2QryV1NDAKIBUoLNrMQxljYwjkH6412fNcj2ZpYb/ogSOWflSoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4nDt2Jo;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF5D606A697
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF5D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4nDt2Jo
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so1179606e0c.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269597; x=1797874397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
        b=a4nDt2JoOZTThv4gRyLtM+Pkf7KVfSVbyQ8/tnQQQSArb+pOm0nDx7IV/usL59VvjS
         kezbShjD/7h9yTYB18kp9ifX4CdxrMpIU2AIjfKq8Dc9+T8hxxTLjy4UkKqn7cgnXEJ9
         U2RMIjXLWhzWUUKsPTS9H3GP1A5nl25+4vE5XH36I0mawHnJtR7PJwFiWKLHhYepC/Sp
         f97rnsfdrvPRfwrEo/C/7BVlALQvdT0MTnoiR4FJEaIVAtuvoCuRCL4ElNOIS3Bk7Nk4
         qCaQir+fKwpvvqD3rTL2hTz23/W3+S3HhHeFYTlTuiP4f+Z2lnPiq4eC1T4zPVkD0TLf
         eu+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269597; x=1797874397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RK0JN2ju7qB1eCGugyljlRyRRV0MYJEwQQP+ioctR4k=;
        b=v0pqiRcAevatsP5yTjHhZ+0TYkp0tEW1SLgNidO1URJcXTFlM7PwNnvzjiUeSv1oh9
         py1akvvd+7ZWntdjMz/HoAWxVuiyes1JzFgtQKKVLy5jhDv2WLquh5dEFbkjLiU2O1/8
         69zNlWjLQBw0j93YoWTP2RPM7HzEl2Vg2y+k4jebnjVHpUCYupFA1FpeYSU7wQE0pKC9
         cpP++B+xsfMWq/0yr2GguoBPDt2VjUNP5/v6q6+uv4RPU/ud9iKnNsAzS8kSpkNmra75
         E2UPVJweyBS9npIQ3h5waLBnmaqR/82xOkQ/+Bls6baF8++2ygr56V4lY57/y+Kam4rn
         HYRA==
X-Gm-Message-State: AB4q+uGeIV6/iku1qQbKF/rcufW8AuH+qTkW5FXs8qiQQTXpus1fvBSK
	9O6OpSctGUgBjd5RXWuZSe/gw9+dszx2ZU2rt1repO/bDfc41Gax0uHzj/6kyx5o
X-Gm-Gg: AZFdTZc2Ngpeq77wQdlGJvpCQVtw+3OWd+lgFnqXMlkh6h+AGWUyn2tv3AI95L8UBZz
	snf+ChPpMOCU4QXawrEMIWLMUfXM8SkS9UgQqmbU9WV28roiImLfeFqJUQochabJx+9kDXGpJgO
	vQ0AoeMS1SaaiDDV+bSc/H+LUZ/HZuz27RjJmG/sSi3lGYMN5fQBE0Z2PvSIuF+yE9BidujG/U+
	HcBKwpVax5h3QsIokuuQBVfzL7AUIvJt9TbeXz1XKfm/ci5pQkNzzPjrJU+dImEauDA2tIul97R
	27jDksuEdix95mCPzvW0Ip7m4TVYM1UAvk9CZ9CpH22v1SXEfOdpVfN2pblFh20lV2r11f8hCRk
	dMhH4ALoIa+WHRlDEelRKRYXqlnV/lBW3zsZquez78TalM8tICJUO7lo/YMMA+JCGu0WCqdzWPd
	4jI0Wf4IlOuPBIKwGQlQq3fsgLyKH3N0NVj9stMqZ9iS94s8hh4eno5dJqPIJFYkVXgieTVlZl2
	24Tp8dmlqylJZHmbnHNJmuxA9vIq/YBN/kgIBuek1EIUF0HeHImWlFJo6wnhQDFx+O3WDTGg7vY
	t0WZPVFrdWKH6WcoSmZO2aRPGq3U5knp39pLBfiJgg3hSElvd+IpZFy65hAhvliHRQUA1xyAyhz
	SyQ2TZwl4soC6pNEwu6kJQCeRroNKfaswm2bYJONLENA/IAbXEiiVPlw=
X-Received: by 2002:a05:6122:4895:b0:5f0:1113:fa02 with SMTP id 71dfb90a1353d-5f180241c92mr3653022e0c.23.1797269596561;
        Mon, 14 Dec 2026 09:33:16 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.15
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:16 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 14/39] emulator: Report the BIGInfo of a new BIG to synchronized receivers
Date: Mon, 14 Dec 2026 12:32:29 -0500
Message-ID: <20261214173255.1070867-15-luiz.dentz@gmail.com>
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

The BIGInfo was only reported along with the periodic advertising report
sent once a receiver synchronized, so a receiver synchronizing to the
periodic advertising of a broadcaster before it created its BIG, e.g.
once the broadcaster restarted, never learned about the BIG.

Report the periodic advertising, with the BIGInfo, to the receivers
already synchronized once a BIG is created.

Assisted-by: OpenCode:claude-opus-5.5
---
 emulator/btdev.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index ad9f68e21daa..fdcbc1a0cab4 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -7664,6 +7664,26 @@ static struct le_big *le_big_new(struct btdev *btdev, uint8_t handle)
 	return big;
 }
 
+/* Receivers already synchronized to the periodic advertising get the
+ * BIGInfo of a new BIG with the next periodic advertising report.
+ */
+static void send_big_info(struct btdev *dev)
+{
+	int i;
+
+	for (i = 0; i < MAX_BTDEV_ENTRIES; i++) {
+		struct btdev *remote = btdev_list[i];
+		struct le_per_adv *pa;
+
+		if (!remote || remote == dev)
+			continue;
+
+		pa = queue_find(remote->le_per_adv, match_remote, dev);
+		if (pa)
+			send_pa(remote, dev, 0, pa->sync_handle);
+	}
+}
+
 static int cmd_create_big_complete(struct btdev *dev, const void *data,
 							uint8_t len)
 {
@@ -7728,8 +7748,13 @@ done:
 
 	free(pdu);
 
+	if (!evt.status)
+		send_big_info(dev);
+
 	return 0;
 }
+
+
 static int cmd_create_big_test(struct btdev *dev, const void *data, uint8_t len)
 {
 	/* TODO */
@@ -8782,6 +8807,9 @@ done:
 
 	free(pdu);
 
+	if (!evt.status)
+		send_big_info(dev);
+
 	return 0;
 }
 
-- 
2.56.1

