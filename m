Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528843;
	b=RBShec8b2uMu1uVB+tJEX7hTu6h/9nTdtJX6573Y7jABqswTaNS9LGanSEkju9SnawLJ
	 AhKjq0Ptl8WWUlUs96OPL6YrH2vyIDujCL3F4kckG8puNB0fLWBDgYHJHCYaejfH6W3Kz
	 fyppw7WtYEmuR2LJVDNzWtY/UHfq0MoE4MAJPpElgSoSrr/dDyaFxyQ7eByEJXPBl62lF
	 dZuzkyyAtcfSDYSTiYxXt9FtMgkL1CmgDBOq8Mk187IEUp0YxDrUjLHsEBBnmguHp5GQX
	 jXoYil2uw0tNVcckn0n3YdUfcIc5UP5X/0QIIQHNuQLKSX4crmnu6Qh0NGRD/s30hdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QARzBqbIAe89FVQIFm8hDO29FLdCe7P39f5xg8hrAw8=;
	b=EIYGyUd5niwgv694Kr65BdazwfLUWRx7sJ8ZAGYrd8pn8vVZcpn/2nRNWq019PGVl+ZB
	 e0+3TgcnbfZUu0Tig70fBg75Ax9gdEFQ5fEq2yNYoOUhIpnIIlKCal+EEQsc5E4/B9+Lf
	 PF2IIIHbrH6mVSlf9OkE3KL/HsQTAzEzAxjK9IMXBb7s4bNbOIB9i4U1eAHYHX4eickIV
	 O1mT5Ys3DlOoEAtr2PeR9ISV5HyqbZzjZzQl507+Or7hS88eI4INevTqkUIx+7rVj/OCu
	 vhHusL+nMbRw2JllRQSenPVZbfPl3yhiaShQIMtKOV1Z+tOqmsy0m8v54Jo4fyqLUrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQz3gbDf;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CD9606A688
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CD9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQz3gbDf
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f19b5ddf98so637348e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528841; x=1798133641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QARzBqbIAe89FVQIFm8hDO29FLdCe7P39f5xg8hrAw8=;
        b=oQz3gbDfNJSveXWfs3Y9O/OEt0STurhqBUYod0tcfJj/SE4Y9bxqx3bSbnAaU3ZNfJ
         tv+jWz74SgZYEX7NZlvZYfkasg0kIZejMJujy1RERk9yVPXRmkAGJhx2G63GY7BmNV0Q
         AFLfddngpfGvxvZDS/f75raljvr5WzojL2cd+/UG7gj2TVJJkKOb07F+XXRofWeiz6P1
         48yKTiqPmtqhcA07brbX8KsWI9FLJAsfIy7OM+jcSDkZIFJI8AOyXH3niZ3CA8493Vlt
         kPQP2Dr1tgdqGBM9Thw4hYFrs+PV+z3b40iiNl5u4vzG8UO/J1xnx12chFgHh8N9vc0y
         HjTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528841; x=1798133641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QARzBqbIAe89FVQIFm8hDO29FLdCe7P39f5xg8hrAw8=;
        b=T4RH+F2xrmJ56U9H1LcDbs00gsBcOt3paOStnpj6pHQeAUzZTNQqGCQojEmIpLZt6a
         udVkaawTIq5szuvy2Id1YQyXVaWohD01cd+l3XOQLSSMfeXXXRzb4S6b8RSHkKZz+kEr
         kHFZtwcoJjRFjU7VCpto124Zv1fAcacCIYcuwXfiQnVtUnxT6AhJrHxsirnqd47DkjVY
         H8OMRBE2tOP5QKTc56bSz/ZlfgOslU4y5LgcUrzL2tPz4TqaT6aXtn+DMneBwDJK+Hu0
         zfynSJ3QGS5uOzjxDi1neGv2nHla0MgqDgtDQV24x79hqV+GS1mrwqslNHLABuvQC2IQ
         Ekng==
X-Gm-Message-State: AB4q+uFF9Tfn3E1GiI9d3KQ6PipaOBPwq7LBASSTIqtBWr34SiHD2u82
	3MbAx+0XctFJlGB2k4gL6767mSaVdQ9hXLKvTGcLkXNoAO0LT+u8t+D86SagRru5wzM=
X-Gm-Gg: AZFdTZe7Shfc4aJvKowgIPiZ+uGHhIC9UNmcjVefPJ5KAgLk2nt87fV34CuLG33huoA
	KhE01esXvxCQAZldB68HfmaDiQkfUa1FhJEMUhjTe5VsD4VlWbJN3YH/ppR3Vj6uGzP2XFVl1lJ
	v75nUZwGT1MPqNYxOT+ZreQSFmd03dq7lVybSlMNpxUn49f4BTEpbN0HbQ5BGlW+czMV1INJTAy
	+2AAFqFb8X36tznK15f3/0/2BX+eTN4VjC9FZDj3P/Y+B0o/wMKKrQVmamMrDAR3jHCyGn+Mewy
	QnW9qbPAHQOgdghI8k49zvmsSWd8SQ6ThlvcAu/F/muhOWW4+RHNYJXqzjdGCtcdok5RIZZ5xLA
	YVblV2rIR6hEP3hfb+WUltVZfyyXSMD3kZdazy4SYrJrSI+BJvA7rYPAdp7aQ62t/Wbd5Zg458t
	+/o5IaTDaQuwD5AULkGYPS0qhZxa2dC/qHAxp7LydV39ri8stNUV5UI4mq2w0wjYOyx7YiDb8nS
	OoPzd+y4STzOvvISU5c9ATGyRxXqfpjTxDsiIlTRlJO3JQzuBIEh0uyegCpL46Z3JnneZxA/Cng
	lq7khzkDBGiuX3Epop7Ph1jFWU7OGYa00qOyOLPzsXWfn2qBHIIgdnz003wEwR6hltjn+4esM+i
	Q4Usa6UrGAwEYltbCvZ+bp6VMyC500OMaRjCVQv9HSMx7o1EWB7Mxca/RKdM32uVz60xxOBHHQb
	MMZcB6q9w7eIV3GjHfTWhBu2g=
X-Received: by 2002:ac5:cd91:0:b0:5f0:1936:4ad with SMTP id 71dfb90a1353d-5f1b853eaa8mr1202295e0c.15.1797528841470;
        Thu, 17 Dec 2026 09:34:01 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1c13f8aa5sm551557e0c.4.2026.12.17.09.34.00
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:34:00 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 6/6] mgmt-tester: Check global RPA rotation after advertising resumes
Date: Thu, 17 Dec 2026 12:33:47 -0500
Message-ID: <20261217173347.918467-7-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217173347.918467-1-luiz.dentz@gmail.com>
References: <20261217173347.918467-1-luiz.dentz@gmail.com>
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

Use the shortest supported RPA timeout and wait for a second address
on handle zero after discovery stops. Check that it matches the new
random address and the other advertising set is restored.

Assisted-by: OpenCode:gpt-6.3-astra
---
 emulator/vhci.c     |  9 ++++++++
 emulator/vhci.h     |  1 +
 tools/mgmt-tester.c | 53 ++++++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 62 insertions(+), 1 deletion(-)

diff --git a/emulator/vhci.c b/emulator/vhci.c
index e524de8637a3..801b3f5d23c1 100644
--- a/emulator/vhci.c
+++ b/emulator/vhci.c
@@ -308,6 +308,15 @@ int vhci_set_force_static_address(struct vhci *vhci, bool enable)
 							sizeof(val));
 }
 
+int vhci_set_rpa_timeout(struct vhci *vhci, uint16_t seconds)
+{
+	char val[6];
+
+	snprintf(val, sizeof(val), "%u", seconds);
+
+	return vhci_debugfs_write(vhci, "rpa_timeout", val, strlen(val));
+}
+
 int vhci_set_quirk_simultaneous_discovery(struct vhci *vhci, bool enable)
 {
 	char val;
diff --git a/emulator/vhci.h b/emulator/vhci.h
index 1efb52f2e391..237d51876fc0 100644
--- a/emulator/vhci.h
+++ b/emulator/vhci.h
@@ -29,6 +29,7 @@ int vhci_set_msft_opcode(struct vhci *vhci, uint16_t opcode);
 int vhci_set_aosp_capable(struct vhci *vhci, bool enable);
 int vhci_set_emu_opcode(struct vhci *vhci, uint16_t opcode);
 int vhci_set_force_static_address(struct vhci *vhci, bool enable);
+int vhci_set_rpa_timeout(struct vhci *vhci, uint16_t seconds);
 int vhci_set_quirk_simultaneous_discovery(struct vhci *vhci, bool enable);
 int vhci_force_devcd(struct vhci *vhci, const void *data, size_t len);
 int vhci_read_devcd(struct vhci *vhci, void *buf, size_t size);
diff --git a/tools/mgmt-tester.c b/tools/mgmt-tester.c
index cf5a3655c4f5..529c9124625b 100644
--- a/tools/mgmt-tester.c
+++ b/tools/mgmt-tester.c
@@ -84,6 +84,8 @@ struct test_data {
 	uint16_t suspended_cmd;
 	bool adv_rpa;
 	uint8_t random_addr[6];
+	uint8_t previous_rpa[6];
+	bool rotate_rpa;
 	bool instance_enabled;
 	bool discov_expired;
 	bool advertising;
@@ -14677,6 +14679,11 @@ static void discov_refresh_cmd(uint16_t opcode, const void *param,
 		set = (const void *) (enable + 1);
 		if (set->handle) {
 			data->instance_enabled = set->handle == 1;
+
+			if (data->previous_rpa[5] && data->advertising &&
+						data->instance_enabled)
+				tester_test_passed();
+
 			return;
 		}
 
@@ -14708,8 +14715,20 @@ static void discov_refresh_cmd(uint16_t opcode, const void *param,
 
 	data->advertising = true;
 
-	if (!test->setup_adv_sets)
+	if (data->previous_rpa[5]) {
+		if (!memcmp(data->previous_rpa, data->random_addr,
+						sizeof(data->random_addr))) {
+			tester_warn("Advertising address did not rotate");
+			tester_test_failed();
+			return;
+		}
+
+		/* Wait for the other advertising set to be restored too. */
+		if (data->instance_enabled)
+			tester_test_passed();
+	} else if (!test->setup_adv_sets) {
 		test_condition_complete(data);
+	}
 }
 
 static void discov_stopped(uint8_t status, uint16_t length,
@@ -14725,6 +14744,17 @@ static void discov_stopped(uint8_t status, uint16_t length,
 		return;
 	}
 
+	if (data->rotate_rpa) {
+		/* Require another address update for handle 0 after resume. */
+		memcpy(data->previous_rpa, data->random_addr,
+						sizeof(data->random_addr));
+		memset(data->random_addr, 0, sizeof(data->random_addr));
+		data->advertising = false;
+		data->instance_enabled = false;
+		data->adv_rpa = false;
+		return;
+	}
+
 	tester_test_passed();
 }
 
@@ -14824,6 +14854,24 @@ static void test_discov_refresh(const void *test_data)
 				discov_refresh_enabled, data, NULL);
 }
 
+static void test_discov_rotate(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	struct vhci *vhci = hciemu_get_vhci(data->hciemu);
+	int err;
+
+	/* The shortest RPA timeout accepted by the kernel is 30 seconds. */
+	err = vhci_set_rpa_timeout(vhci, 30);
+	if (err) {
+		tester_warn("Unable to set RPA timeout: %s", strerror(-err));
+		tester_test_abort();
+		return;
+	}
+
+	data->rotate_rpa = true;
+	test_discov_refresh(test_data);
+}
+
 #define MAX_COREDUMP_BUF_LEN	512
 
 static const struct devcoredump_test_data data_complete_dump = {
@@ -17047,6 +17095,9 @@ int main(int argc, char *argv[])
 	test_bredrle50_full("Set discoverable - Refresh RPA with two sets",
 				&discov_multi, setup_command_generic,
 				test_discov_refresh, 5);
+	test_bredrle50_full("Set discoverable - Rotate RPA with two sets",
+				&discov_multi, setup_command_generic,
+				test_discov_rotate, 40);
 
 	test_bredrle50_full("Resume - Expire discoverable timeout on suspend",
 				&suspend_discov_timeout, NULL,
-- 
2.56.1

